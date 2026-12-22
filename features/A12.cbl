       IDENTIFICATION DIVISION.
       PROGRAM-ID. A12-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(5).
       01 B PIC 9 VALUE 3.
       PROCEDURE DIVISION.
           COMPUTE A = 2 ** B + 10 ** 2.
           DISPLAY A.
           COMPUTE A = 2 * 3 ** 2.
           DISPLAY A.
           STOP RUN.
