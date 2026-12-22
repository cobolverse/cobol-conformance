       IDENTIFICATION DIVISION.
       PROGRAM-ID. D12-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 N PIC 9 VALUE 5.
       01 T.
          05 E PIC X OCCURS 1 TO 5 TIMES DEPENDING ON N.
       01 X PIC X(7).
       PROCEDURE DIVISION.
           MOVE "ABCDE" TO T.
           MOVE 2 TO N.
           MOVE T TO X.
           DISPLAY "[" X "]".
           STOP RUN.
