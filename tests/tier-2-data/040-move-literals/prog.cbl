      * 040-move-literals (tier 2)
      * MOVE literal to PIC X and PIC A; padding
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0040.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-X PIC X(10) VALUE SPACES.
       77 WS-A PIC A(5) VALUE SPACES.
       PROCEDURE DIVISION.
       MAIN.
           MOVE "COBOL" TO WS-X
           MOVE "ABC" TO WS-A
           DISPLAY WS-X WS-A
           STOP RUN.
