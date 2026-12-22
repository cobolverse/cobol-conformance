       IDENTIFICATION DIVISION.
       PROGRAM-ID. F15-PACKED.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "probe.dat"
               ORGANIZATION IS SEQUENTIAL.
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1.
          05 A PIC 9(3).
          05 B PIC S9(4)V9 PACKED-DECIMAL.
       PROCEDURE DIVISION.
           OPEN OUTPUT F1. MOVE 7 TO A. MOVE -12.5 TO B.
           WRITE R1. CLOSE F1.
           OPEN INPUT F1.
           READ F1 AT END DISPLAY "END" END-READ.
           DISPLAY A.
           IF B = -12.5 DISPLAY "-12.5".
           CLOSE F1.
           STOP RUN.
