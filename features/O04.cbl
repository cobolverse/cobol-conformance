       IDENTIFICATION DIVISION.
       PROGRAM-ID. O04-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 D PIC 9(6).
       01 R REDEFINES D.
          05 YY PIC 99.
          05 MM PIC 99.
          05 DD PIC 99.
       PROCEDURE DIVISION.
           ACCEPT D FROM DATE.
           IF MM > 0 AND MM < 13 AND DD > 0 AND DD < 32
               DISPLAY "A DATE".
           STOP RUN.
