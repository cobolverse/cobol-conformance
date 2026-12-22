       IDENTIFICATION DIVISION.
       PROGRAM-ID. D15-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC X(5) JUSTIFIED RIGHT.
       PROCEDURE DIVISION.
           MOVE "ABC" TO A.
           DISPLAY "[" A "]".
           MOVE "ABCDEFG" TO A.
           DISPLAY "[" A "]".
           STOP RUN.
