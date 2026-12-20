      * 050-group-fields (tier 2)
      * 01 group with 02 subordinates and VALUE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0050.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-REC.
           02 WS-N PIC 9(3) VALUE 12.
           02 WS-S PIC X(3) VALUE "ab".
       PROCEDURE DIVISION.
       MAIN.
           DISPLAY WS-N
           DISPLAY WS-S
           STOP RUN.
