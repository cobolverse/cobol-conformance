       IDENTIFICATION DIVISION.
       PROGRAM-ID. F08-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "probe.idx"
               ORGANIZATION IS INDEXED ACCESS MODE IS DYNAMIC
               RECORD KEY IS K1.
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1.
          05 K1 PIC 9(2).
          05 V1 PIC X(3).
       PROCEDURE DIVISION.
           OPEN OUTPUT F1.
           MOVE "20TWO" TO R1. WRITE R1.
           MOVE "10ONE" TO R1. WRITE R1.
           MOVE "30TRE" TO R1. WRITE R1.
           CLOSE F1.
           OPEN INPUT F1.
           MOVE 20 TO K1.
           READ F1. DISPLAY R1.
           READ F1 NEXT RECORD. DISPLAY R1.
           MOVE 10 TO K1.
           READ F1. DISPLAY R1.
           CLOSE F1.
           STOP RUN.
