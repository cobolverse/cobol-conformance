       IDENTIFICATION DIVISION.
       PROGRAM-ID. M09-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC X(6) VALUE "ABCDEF".
       01 I PIC 9 VALUE 2.
       PROCEDURE DIVISION.
           DISPLAY A(I + 1:I * 2 - 1).
           MOVE "?" TO A(I * 3 - 1:1).
           DISPLAY A.
           STOP RUN.
