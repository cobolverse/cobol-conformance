      * 140-refmod (tier 6)
      * Reference modification X(start:length)
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0140.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-DATE PIC X(8) VALUE "20261220".
       PROCEDURE DIVISION.
       MAIN.
           DISPLAY WS-DATE(1:4)
           STOP RUN.
