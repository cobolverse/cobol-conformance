      * 040-move-literals (tier 2)
      * MOVE literal to PIC X; right-padding
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0040.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-X PIC X(10) VALUE SPACES.
       PROCEDURE DIVISION.
       MAIN.
           MOVE "COBOL" TO WS-X
           DISPLAY WS-X
           STOP RUN.
