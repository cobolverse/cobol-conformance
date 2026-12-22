       IDENTIFICATION DIVISION.
       PROGRAM-ID. C15-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 N PIC 9 VALUE 2.
       PROCEDURE DIVISION.
       MAIN-PARA.
           GO TO P1 P2 P3 DEPENDING ON N.
       FELL-THROUGH.
           DISPLAY "FELL THROUGH".
           STOP RUN.
       P1.
           DISPLAY "P1".
       P2.
           DISPLAY "P2".
       P3.
           DISPLAY "P3".
           MOVE 9 TO N.
           GO TO MAIN-PARA.
