       IDENTIFICATION DIVISION.
       PROGRAM-ID. M10-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G1.
          05 SUB1.
             10 A PIC X VALUE "1".
       01 G2.
          05 SUB1.
             10 A PIC X VALUE "2".
       PROCEDURE DIVISION.
           DISPLAY A OF G1 A IN SUB1 OF G2.
           MOVE A OF G2 TO A OF SUB1 OF G1.
           DISPLAY G1.
           STOP RUN.
