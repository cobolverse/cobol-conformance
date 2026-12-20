      * 030-pic9-value (tier 2)
      * PIC 9 with VALUE; numeric DISPLAY
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0030.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-N PIC 9(5) VALUE 1234.
       PROCEDURE DIVISION.
       MAIN.
           DISPLAY WS-N
           STOP RUN.
