       IDENTIFICATION DIVISION.
       PROGRAM-ID. K04-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 S PIC X VALUE "Y".
          88 IS-YES VALUE "Y".
          88 IS-NO VALUE "N".
       PROCEDURE DIVISION.
           IF IS-YES DISPLAY "YES".
           IF NOT IS-NO AND IS-YES DISPLAY "NOT NO".
           PERFORM UNTIL IS-NO
               MOVE "N" TO S
           END-PERFORM.
           EVALUATE TRUE
               WHEN IS-YES DISPLAY "YES"
               WHEN IS-NO DISPLAY "NO"
           END-EVALUATE.
           STOP RUN.
