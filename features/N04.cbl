       IDENTIFICATION DIVISION.
       PROGRAM-ID. N04-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC S9(5)V99 VALUE -1234.5.
       01 E1 PIC ZZ,ZZ9.99-.
       01 E2 PIC ZZ,ZZ9.99+.
       PROCEDURE DIVISION.
           MOVE A TO E1.
           DISPLAY "[" E1 "]".
           MOVE 5 TO E1 E2.
           DISPLAY "[" E1 "][" E2 "]".
           STOP RUN.
