       IDENTIFICATION DIVISION.
       PROGRAM-ID. M11-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 E PIC 9 OCCURS 5.
       01 I PIC 9 VALUE 2.
       PROCEDURE DIVISION.
           MOVE 7 TO E (I).
           MOVE 8 TO E(I + 1).
           MOVE E(I) TO E(I - 1).
           DISPLAY E(1) E(2) E(3).
           STOP RUN.
