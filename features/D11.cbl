       IDENTIFICATION DIVISION.
       PROGRAM-ID. D11-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 LINE-T OCCURS 2.
             10 CELL PIC 9 OCCURS 3.
       PROCEDURE DIVISION.
           MOVE 1 TO CELL(1, 3).
           MOVE 2 TO CELL(2 1).
           MOVE 3 TO CELL(2, 2).
           DISPLAY CELL(1, 3) CELL(2, 1) CELL(2, 2).
           STOP RUN.
