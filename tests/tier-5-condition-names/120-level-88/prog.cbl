      * 120-level-88 (tier 5)
      * LEVEL 88 condition name with VALUE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0120.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-STATUS PIC XX VALUE SPACES.
       88 WS-OK VALUE "OK".
       PROCEDURE DIVISION.
       MAIN.
           MOVE "OK" TO WS-STATUS
           IF WS-OK
               DISPLAY "valid"
           END-IF
           STOP RUN.
