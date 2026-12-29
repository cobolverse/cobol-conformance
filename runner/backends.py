"""The compilers: how to find each one, build a program with it and run it.

A backend turns one COBOL source file into something runnable:

    available()       (ok, reason it isn't)
    version()         one line for the scoreboard
    build(src, dir)   Built(ok, stage, error)
    run(src, dir)     the command that runs what build() made

build() says which half failed. stage "rejected" means the compiler refused
the program with a message of its own. stage "broken" means it accepted the
program and then crashed, or wrote code its own back end can't compile.
"""

import os
import re
import shutil
import subprocess
import sys
from collections import namedtuple

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
TIMEOUT = 60
EXE = ".exe" if os.name == "nt" else ""

Built = namedtuple("Built", "ok stage error")
Ran = namedtuple("Ran", "rc stdout stderr")
OK = Built(True, "", "")

CRASH = re.compile(r"internal compiler error|panicked at|Traceback \(most|"
                   r"Segmentation fault|Aborted|unexpected signal", re.I)


def sh(cmd, cwd, env=None, stdin="", timeout=TIMEOUT):
    """Run a command. rc is negative when a signal killed it, 124 on timeout."""
    try:
        p = subprocess.run(cmd, cwd=cwd, input=stdin, capture_output=True,
                           text=True, errors="replace", timeout=timeout,
                           env={**os.environ, **(env or {})})
        return Ran(p.returncode, p.stdout, p.stderr)
    except subprocess.TimeoutExpired:
        return Ran(124, "", f"timed out after {timeout} s")


def sibling(var, repo, *path):
    """$VAR, or the file inside a checkout next to this one, or in deps/."""
    if os.environ.get(var):
        return os.environ[var]
    for base in (os.path.join(ROOT, "deps"), os.path.dirname(ROOT)):
        p = os.path.join(base, repo, *path)
        if os.path.exists(p):
            return p
    return None


def git_version(path):
    """The commit a checkout is at: "3f2a91c, 2026-12-20"."""
    r = sh(["git", "-c", "safe.directory=*", "log", "-1", "--abbrev=7",
            "--format=%h, %cs"], os.path.dirname(os.path.abspath(path)))
    return r.stdout.strip()


class Backend:
    name = title = url = about = ""
    env = {}
    names = {}      # implementor-names this compiler spells its own way

    def available(self):
        return True, ""

    def version(self):
        return ""

    def build(self, src, workdir):
        raise NotImplementedError

    def run_command(self, src, workdir):
        return [os.path.join(workdir, "prog" + EXE)]

    def compile_step(self, cmd, workdir, stage="rejected"):
        r = sh(cmd, workdir, self.env)
        if r.rc == 0:
            return OK
        text = (r.stderr.strip() or r.stdout.strip() or f"exit {r.rc}")
        if r.rc < 0 or CRASH.search(text):
            stage = "broken"
        return Built(False, stage, text)

    def run(self, src, workdir, env=None, stdin=""):
        return sh(self.run_command(src, workdir), workdir,
                  {**self.env, **(env or {})}, stdin)

    def build_and_run(self, src, workdir):
        """(compile_rc, run_rc, stdout, stderr), for the tier suite."""
        b = self.build(src, workdir)
        if not b.ok:
            return 1, None, "", b.error[-2000:]
        r = self.run(src, workdir)
        return 0, r.rc, r.stdout, r.stderr[-2000:]


class GnuCOBOL(Backend):
    name, title = "gnucobol", "GnuCOBOL 3.2"
    url = "https://gnucobol.sourceforge.io/"
    about = "COBOL to C. The reference: it must pass every test it isn't excused from."
    # The distribution's default flags define _FORTIFY_SOURCE twice.
    env = {"COB_CFLAGS": "-pipe"}
    names = {"UPSI-0": "SWITCH-1"}

    def cobc(self):
        return os.environ.get("COBC", "cobc")

    def available(self):
        if shutil.which(self.cobc()):
            return True, ""
        return False, "cobc not found (set $COBC or install GnuCOBOL)"

    def version(self):
        return sh([self.cobc(), "--version"], ROOT, self.env).stdout.split("\n")[0]

    def build(self, src, workdir):
        return self.compile_step([self.cobc(), "-x", "-o", "prog" + EXE, src], workdir)


class GnuCOBOL4(GnuCOBOL):
    name, title = "gnucobol4", "GnuCOBOL 4 snapshot"
    about = ("The 2020 development snapshot that Debian and Ubuntu ship as "
             "gnucobol4. Not a release.")

    # It can't be installed next to gnucobol3, so scripts/get-compilers.sh
    # unpacks it into a directory of its own and this points everything there.
    def __init__(self):
        root = os.environ.get("GNUCOBOL4_ROOT") or os.path.join(ROOT, "deps", "gnucobol4")
        self.root = root
        lib = os.path.join(root, "usr/lib/x86_64-linux-gnu")
        self.env = {
            "COB_CONFIG_DIR": os.path.join(root, "etc/gnucobol"),
            "COB_COPY_DIR": os.path.join(root, "usr/share/gnucobol/copy"),
            "COB_CFLAGS": "-pipe -I" + os.path.join(root, "usr/include"),
            "COB_LDFLAGS": "-L" + lib,
            "LD_LIBRARY_PATH": lib,
        }

    def cobc(self):
        return os.path.join(self.root, "usr/bin/cobc")

    def available(self):
        if os.path.exists(self.cobc()):
            return True, ""
        return False, "not unpacked (run scripts/get-compilers.sh or set $GNUCOBOL4_ROOT)"


class Gcobol(Backend):
    name, title = "gcobol", "gcobol 16"
    url = "https://gcc.gnu.org/onlinedocs/gcc-16.1.0/gcobol/"
    about = "GCC's COBOL front end, straight to machine code."

    def gcobol(self):
        for c in (os.environ.get("GCOBOL"), "gcobol-16", "gcobol"):
            if c and shutil.which(c):
                return c
        return None

    def available(self):
        if self.gcobol():
            return True, ""
        return False, "gcobol not found (set $GCOBOL or install gcobol-16)"

    def version(self):
        return sh([self.gcobol(), "--version"], ROOT).stdout.split("\n")[0]

    # -rdynamic lets CALL find a program by a name held in a data item.
    # The dialects are the counterpart of GnuCOBOL's permissive default.
    FLAGS = ["-main", "-rdynamic", "-dialect", "ibm", "-dialect", "mf", "-dialect", "gnu"]

    def build(self, src, workdir):
        return self.compile_step([self.gcobol(), *self.FLAGS, "-o", "prog", src], workdir)


class Cobol2Rust(Backend):
    name, title = "cobol2rust", "cobol2rust"
    url = "https://github.com/cobolverse/cobol2rust"
    about = "COBOL to Rust, then rustc."

    def __init__(self):
        self.c2r = sibling("COBOL2RUST", "cobol2rust", "cobol2rust.py")
        self.rustc = os.environ.get("RUSTC", "rustc")

    def available(self):
        if not shutil.which(self.rustc):
            return False, "rustc not found (set $RUSTC)"
        if not self.c2r:
            return False, "cobol2rust.py not found (set $COBOL2RUST or clone ../cobol2rust)"
        return True, ""

    def version(self):
        return git_version(self.c2r)

    def build(self, src, workdir):
        b = self.compile_step([sys.executable, self.c2r, src, "-o", "prog.rs"], workdir)
        if not b.ok:
            return b
        return self.compile_step([self.rustc, "-O", "-A", "warnings", "prog.rs", "-o",
                                  "prog" + EXE], workdir, "broken")


class Ferrobol(Backend):
    name, title = "ferrobol", "ferrobol"
    url = "https://github.com/cobolverse/ferrobol"
    about = "COBOL to bytecode, in Rust. Runs on its own virtual machine."

    def __init__(self):
        self.exe = sibling("FERROBOL", "ferrobol", "target", "release", "ferrobol" + EXE)

    def available(self):
        if self.exe:
            return True, ""
        return False, "ferrobol not built (set $FERROBOL or build ../ferrobol)"

    def version(self):
        return git_version(self.exe)

    def build(self, src, workdir):
        return self.compile_step([self.exe, src, "--no-run"], workdir)

    def run_command(self, src, workdir):
        return [self.exe, src]


class Ourobol(Backend):
    name, title = "ourobol", "ourobol"
    url = "https://github.com/cobolverse/ourobol"
    about = "The COBOL compiler written in COBOL. COBOL to C."

    def __init__(self):
        self.root = sibling("OUROBOL", "ourobol")

    def available(self):
        if self.root and os.path.exists(os.path.join(self.root, "build", "ouro")):
            return True, ""
        return False, "ourobol not built (set $OUROBOL or run make in ../ourobol)"

    def version(self):
        return git_version(os.path.join(self.root, "README.md"))

    def build(self, src, workdir):
        o = self.root
        b = self.compile_step([os.path.join(o, "bin", "ourobol-c"),
                               os.path.join(o, "build", "ouro"), src, "prog.c"], workdir)
        if not b.ok:
            return b
        return self.compile_step([os.environ.get("CC", "cc"), "-O1", "-w", "-I",
                                  os.path.join(o, "rt"), "-o", "prog", "prog.c"],
                                 workdir, "broken")


class Cobasm(Backend):
    name, title = "cobasm", "cobasm"
    url = "https://github.com/cobolverse/cobasm"
    about = "COBOL to x86-64 assembly. A static program, without a C library."

    def __init__(self):
        self.py = sibling("COBASM", "cobasm", "cobasm.py")

    def available(self):
        if not (shutil.which("as") and shutil.which("ld")):
            return False, "as and ld not found (install binutils)"
        if not self.py:
            return False, "cobasm.py not found (set $COBASM or clone ../cobasm)"
        return True, ""

    def version(self):
        return git_version(self.py)

    def build(self, src, workdir):
        return self.compile_step([sys.executable, self.py, src, "-o", "prog"], workdir)


BACKENDS = {b.name: b for b in
            (GnuCOBOL, GnuCOBOL4, Gcobol, Cobol2Rust, Ferrobol, Ourobol,
             Cobasm)}
