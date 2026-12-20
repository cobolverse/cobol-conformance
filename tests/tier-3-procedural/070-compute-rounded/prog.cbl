      * 070-compute-rounded (tier 3)
      * COMPUTE with ROUNDED
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0070.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-A PIC 9(3) VALUE 10.
       77 WS-B PIC 9(3) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           COMPUTE WS-B = WS-A / 3 ROUNDED
           DISPLAY WS-B
           STOP RUN.
