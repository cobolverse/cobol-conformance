       IDENTIFICATION DIVISION.
       PROGRAM-ID. A10-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(3) VALUE 7.
       01 B PIC S9(5)V99.
       PROCEDURE DIVISION.
           COMPUTE B = (A + 3) * 2.5 - A * -1.
           IF B = 32 DISPLAY "32".
           COMPUTE B = - (A - 10) - 50.
           IF B = -47 DISPLAY "-47".
           STOP RUN.
