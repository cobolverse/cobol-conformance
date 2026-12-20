      * 110-inspect-tallying (tier 4)
      * INSPECT TALLYING FOR ALL
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0110.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-S PIC X(10) VALUE "banana".
       77 WS-N PIC 9(2) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           INSPECT WS-S TALLYING WS-N FOR ALL "a"
           DISPLAY WS-N
           STOP RUN.
