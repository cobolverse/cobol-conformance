       IDENTIFICATION DIVISION.
       PROGRAM-ID. N06-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G.
          05 N PIC 9(3)V9 VALUE 12.3.
       01 X PIC X(4).
       PROCEDURE DIVISION.
           MOVE G TO X.
           DISPLAY X.
           STOP RUN.
