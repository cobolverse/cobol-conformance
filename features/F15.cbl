       IDENTIFICATION DIVISION.
       PROGRAM-ID. F15-PROBE.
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
          05 B PIC X(3).
       PROCEDURE DIVISION.
           OPEN OUTPUT F1.
           MOVE 7 TO A. MOVE "ABC" TO B. WRITE R1.
           MOVE 8 TO A. MOVE "DE" TO B. WRITE R1.
           CLOSE F1.
           OPEN INPUT F1.
           READ F1 AT END DISPLAY "END" END-READ.
           DISPLAY A B.
           READ F1 AT END DISPLAY "END" END-READ.
           DISPLAY A B.
           CLOSE F1.
           STOP RUN.
