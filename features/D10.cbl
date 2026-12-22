       IDENTIFICATION DIVISION.
       PROGRAM-ID. D10-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 ROW OCCURS 3 TIMES.
             10 R-NAME PIC X(3).
             10 R-QTY PIC 9(2).
       PROCEDURE DIVISION.
           MOVE "ONE" TO R-NAME(1). MOVE 1 TO R-QTY(1).
           MOVE "TWO" TO R-NAME(2). MOVE 2 TO R-QTY(2).
           MOVE ROW(1) TO ROW(3).
           ADD 10 TO R-QTY(3).
           DISPLAY R-NAME(2) R-QTY(2) R-NAME(3) R-QTY(3).
           STOP RUN.
