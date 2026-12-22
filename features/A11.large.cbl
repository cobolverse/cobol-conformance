       IDENTIFICATION DIVISION.
       PROGRAM-ID. A11-LARGE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(9) VALUE 999999999.
       01 B PIC 9(18).
       PROCEDURE DIVISION.
           COMPUTE B = A * A.
           DISPLAY B.
           COMPUTE B = B / 3.
           DISPLAY B.
           STOP RUN.
