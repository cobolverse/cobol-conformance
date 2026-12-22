       IDENTIFICATION DIVISION.
       PROGRAM-ID. A09-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 99 VALUE 90.
       PROCEDURE DIVISION.
           ADD 20 TO A
               ON SIZE ERROR DISPLAY "TOO BIG"
               NOT ON SIZE ERROR DISPLAY "FITS"
           END-ADD.
           DISPLAY A.
           ADD 5 TO A
               ON SIZE ERROR DISPLAY "TOO BIG"
               NOT ON SIZE ERROR DISPLAY "FITS"
           END-ADD.
           DISPLAY A.
           STOP RUN.
