       IDENTIFICATION DIVISION.
       PROGRAM-ID. O06-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC X(7).
       01 B PIC X(2).
       PROCEDURE DIVISION.
           ACCEPT A.
           ACCEPT B.
           DISPLAY "[" A "][" B "]".
           STOP RUN.
