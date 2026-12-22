       IDENTIFICATION DIVISION.
       PROGRAM-ID. A11-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(3)V9(4) VALUE 1.
       01 B PIC 9(2)V9 VALUE 3.
       01 R PIC 9(3)V9(6).
       01 I PIC 9(3).
       PROCEDURE DIVISION.
           COMPUTE R = A / B.
           DISPLAY R.
           COMPUTE R = (A + 0.0001) / 7.
           DISPLAY R.
           COMPUTE I = 7 / 2.
           DISPLAY I.
           COMPUTE R = 7 / 2 + 0.25.
           DISPLAY R.
           STOP RUN.
