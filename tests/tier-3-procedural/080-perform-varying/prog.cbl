      * 080-perform-varying (tier 3)
      * PERFORM VARYING loop and ADD
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0080.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-TOTAL PIC 9(4) VALUE 0.
       77 WS-I PIC 9(2) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 10
               ADD WS-I TO WS-TOTAL
           END-PERFORM
           DISPLAY WS-TOTAL
           STOP RUN.
