       IDENTIFICATION DIVISION.
       PROGRAM-ID. D11-THREE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 PLANE OCCURS 2.
             10 LINE-T OCCURS 3.
                15 CELL PIC 9 OCCURS 2.
       PROCEDURE DIVISION.
           MOVE 7 TO CELL(1, 3, 2).
           MOVE 8 TO CELL(2, 1, 1).
           DISPLAY CELL(1, 3, 2) CELL(2, 1, 1).
           STOP RUN.
