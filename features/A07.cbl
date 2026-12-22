       IDENTIFICATION DIVISION.
       PROGRAM-ID. A07-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(3)V9.
       01 B PIC S9(3) VALUE 0.
       PROCEDURE DIVISION.
           COMPUTE A ROUNDED = 2.25.
           DISPLAY A.
           ADD -2.5 TO B ROUNDED.
           IF B = -3 DISPLAY "-3".
           DIVIDE 2 BY 3 GIVING A ROUNDED.
           DISPLAY A.
           STOP RUN.
