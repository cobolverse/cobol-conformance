       IDENTIFICATION DIVISION.
       PROGRAM-ID. N14-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC X(2) COMP-X.
       01 G REDEFINES A.
          05 B PIC X COMP-X OCCURS 2.
       01 E PIC 9(5).
       PROCEDURE DIVISION.
           MOVE 513 TO A.
           MOVE B(1) TO E. DISPLAY E.
           MOVE B(2) TO E. DISPLAY E.
           MOVE 65535 TO A.
           MOVE A TO E. DISPLAY E.
           STOP RUN.
