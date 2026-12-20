      * 045-pic-a-alphabetic (tier 2)
      * PIC A (alphabetic) item, MOVE and DISPLAY
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0045.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-A PIC A(5) VALUE SPACES.
       PROCEDURE DIVISION.
       MAIN.
           MOVE "ABC" TO WS-A
           DISPLAY WS-A
           STOP RUN.
