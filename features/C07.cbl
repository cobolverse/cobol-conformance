       IDENTIFICATION DIVISION.
       PROGRAM-ID. C07-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 N PIC 9 VALUE 0.
       PROCEDURE DIVISION.
       MAIN-PARA.
           PERFORM P1 THRU P3.
           DISPLAY "BACK".
           STOP RUN.
       P1.
           ADD 1 TO N.
           DISPLAY "P1 " N.
           IF N = 2 GO TO P3.
       P2.
           DISPLAY "P2".
           GO TO P1.
       P3.
           DISPLAY "P3".
