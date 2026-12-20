      * 060-move-if-else (tier 3)
      * MOVE and IF/ELSE/END-IF
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0060.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-N PIC 9(2) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           MOVE 5 TO WS-N
           IF WS-N > 3
               DISPLAY "big"
           ELSE
               DISPLAY "small"
           END-IF
           STOP RUN.
