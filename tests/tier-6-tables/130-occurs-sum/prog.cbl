      * 130-occurs-sum (tier 6)
      * OCCURS table with subscripted ADD in a l
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONF0130.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-SUM PIC 9(4) VALUE 0.
       01 WS-TABLE.
           02 WS-ELM PIC 9(3) OCCURS 5 TIMES.
       77 WS-I PIC 9(2) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5
               MOVE WS-I TO WS-ELM(WS-I)
               ADD WS-ELM(WS-I) TO WS-SUM
           END-PERFORM
           DISPLAY WS-SUM
           STOP RUN.
