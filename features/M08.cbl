       IDENTIFICATION DIVISION.
       PROGRAM-ID. M08-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC X(6) VALUE "ABCDEF".
       PROCEDURE DIVISION.
           MOVE "XY" TO A(2:3).
           DISPLAY "[" A "]".
           MOVE ALL "*" TO A(5:).
           DISPLAY "[" A "]".
           STOP RUN.
