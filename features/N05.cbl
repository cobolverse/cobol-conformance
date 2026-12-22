       IDENTIFICATION DIVISION.
       PROGRAM-ID. N05-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC A(5).
       PROCEDURE DIVISION.
           MOVE "ABC" TO A.
           DISPLAY "[" A "]".
           STOP RUN.
