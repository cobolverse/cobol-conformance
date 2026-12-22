// The filters, and the details behind each row. The table itself is in the
// HTML (runner/build_site.py), so the page works without this.
const rows = [...document.querySelectorAll('.probe')];
const form = document.getElementById('filters');
const words = { wrong: 'wrong result', broken: 'breaks', refused: 'refused' };
let data;

const el = (tag, text, cls) => {
  const e = document.createElement(tag);
  if (text != null) e.textContent = text;
  if (cls) e.className = cls;
  return e;
};
const block = (title, text) => [el('h4', title), el('pre', text)];

async function details(id) {
  data ??= await fetch('data/scoreboard.json').then(r => {
    if (!r.ok) throw new Error(r.status);
    return r.json();
  });
  const probe = data.probes.find(p => p.id === id);
  const cols = el('div', null, 'cols');
  const left = el('div');
  const right = el('div', null, 'out');
  for (const note of [probe.note, probe.reference_misses]) if (note) right.append(el('p', note));
  left.append(...block(`${id}.cbl`, probe.source));
  if (probe.input) left.append(...block('Standard input', probe.input));
  right.append(...block(probe.exit ? `Expected output, and exit status ${probe.exit}` : 'Expected output', probe.expected));

  // Compilers that did exactly the same thing share a block.
  const same = new Map();
  for (const c of data.compilers) {
    const r = data.results[c.id][id];
    if (r.verdict === 'pass') continue;
    const said = [r.stdout, r.message].filter(Boolean).join('\n')
      || (probe.exit ? 'The output is right.' : '(no output)');
    const text = r.exit != null ? `${said}\n(exit status ${r.exit})`
      : said;
    const key = `${words[r.verdict]}\n${text}`;
    same.set(key, [...(same.get(key) ?? []), c.title]);
  }
  for (const [key, who] of same) {
    const cut = key.indexOf('\n');
    right.append(...block(`${who.join(', ')}: ${key.slice(0, cut)}`, key.slice(cut + 1)));
  }
  if (!same.size) right.append(el('p', 'Every compiler prints it.'));
  cols.append(left, right);
  return cols;
}

async function toggle(row, open = !row.classList.contains('open')) {
  if (open === row.classList.contains('open')) return;
  row.classList.toggle('open', open);
  row.querySelector('a').setAttribute('aria-expanded', open);
  if (!open) { row.nextElementSibling.remove(); return; }
  const detail = el('tr', null, 'detail');
  const cell = el('td', 'Loading');
  cell.colSpan = row.cells.length;
  detail.append(cell);
  row.after(detail);
  try {
    cell.replaceChildren(await details(row.id));
  } catch {
    cell.textContent = 'The details did not load. Check your connection, then close and open the row.';
  }
}

for (const row of rows) {
  row.querySelector('a').setAttribute('aria-expanded', 'false');
  row.addEventListener('click', e => {
    if (e.metaKey || e.ctrlKey || e.shiftKey || !e.target.closest('a, td')) return;
    e.preventDefault();
    toggle(row);
    history.replaceState(null, '', row.classList.contains('open') ? `#${row.id}` : location.pathname + location.search);
  });
}

const wants = {
  '': () => true,
  miss: v => v !== 'pass',
  bad: v => v === 'wrong' || v === 'broken',
  refused: v => v === 'refused',
  pass: v => v === 'pass',
};
function filter() {
  const q = form.q.value.trim().toLowerCase();
  const want = wants[form.v.value];
  let shown = 0;
  for (const row of rows) {
    const cells = [...row.querySelectorAll('td')].filter(td => !form.c.value || td.dataset.c === form.c.value);
    const ok = (!q || `${row.id} ${row.cells[0].textContent}`.toLowerCase().includes(q))
      && cells.some(td => want(td.dataset.v));
    if (!ok) toggle(row, false);
    row.hidden = !ok;
    row.style.display = ok ? '' : 'none';
    shown += ok;
  }
  for (const body of document.querySelectorAll('.features tbody')) {
    body.style.display = rows.some(r => r.parentNode === body && !r.hidden) ? '' : 'none';
  }
  form.querySelector('output').textContent = shown ? `${shown} of ${rows.length} features` : 'Nothing matches. Clear a filter to see more.';
}
form.hidden = false;
form.addEventListener('input', filter);
form.addEventListener('submit', e => e.preventDefault());
filter();

function openLinked() {
  const row = rows.find(r => r.id === decodeURIComponent(location.hash.slice(1)));
  if (row) { toggle(row, true); row.scrollIntoView(); }
}
addEventListener('hashchange', openLinked);
openLinked();
