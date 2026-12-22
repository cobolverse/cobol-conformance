       IDENTIFICATION DIVISION.
       PROGRAM-ID. C09-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 N PIC 9 VALUE 0.
       PROCEDURE DIVISION.
       MAIN-PARA.
           PERFORM UNTIL N > 2
               DISPLAY N
               ADD 1 TO N
           END-PERFORM.
           PERFORM STEP-UP UNTIL N = 5.
           STOP RUN.
       STEP-UP.
           ADD 1 TO N.
           DISPLAY "STEP " N.
