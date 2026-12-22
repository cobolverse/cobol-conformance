       IDENTIFICATION DIVISION.
       PROGRAM-ID. F23-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "in.dat" ORGANIZATION IS SEQUENTIAL.
           SELECT F2 ASSIGN TO "out.dat" ORGANIZATION IS SEQUENTIAL.
           SELECT S1 ASSIGN TO "sort.tmp".
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1 PIC X(3).
       FD F2.
       01 R2 PIC X(3).
       SD S1.
       01 SR.
          05 SK PIC 9(2).
          05 SV PIC X.
       PROCEDURE DIVISION.
           OPEN OUTPUT F1.
           MOVE "30C" TO R1. WRITE R1.
           MOVE "10A" TO R1. WRITE R1.
           MOVE "20B" TO R1. WRITE R1.
           CLOSE F1.
           SORT S1 ON ASCENDING KEY SK USING F1 GIVING F2.
           OPEN INPUT F2.
           READ F2. DISPLAY R2.
           READ F2. DISPLAY R2.
           READ F2. DISPLAY R2.
           CLOSE F2.
           STOP RUN.
