       IDENTIFICATION DIVISION.
       PROGRAM-ID. D16-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(3) BLANK WHEN ZERO.
       PROCEDURE DIVISION.
           MOVE 0 TO A.
           DISPLAY "[" A "]".
           MOVE 5 TO A.
           DISPLAY "[" A "]".
           STOP RUN.
