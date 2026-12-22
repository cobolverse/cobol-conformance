       IDENTIFICATION DIVISION.
       PROGRAM-ID. C01-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9 VALUE 5.
       PROCEDURE DIVISION.
           IF A > 3
               IF A > 7
                   DISPLAY "BIG"
               ELSE
                   DISPLAY "MEDIUM"
               END-IF
               DISPLAY "OVER 3"
           ELSE
               DISPLAY "SMALL"
           END-IF.
           STOP RUN.
