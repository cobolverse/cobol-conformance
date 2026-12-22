       IDENTIFICATION DIVISION.
       PROGRAM-ID. F06-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "probe.idx"
               ORGANIZATION IS INDEXED ACCESS MODE IS DYNAMIC
               RECORD KEY IS K1
               ALTERNATE RECORD KEY IS K2 WITH DUPLICATES.
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1.
          05 K1 PIC 9(2).
          05 K2 PIC X(3).
       PROCEDURE DIVISION.
           OPEN OUTPUT F1.
           MOVE "10RED" TO R1. WRITE R1.
           MOVE "20BLU" TO R1. WRITE R1.
           MOVE "30RED" TO R1. WRITE R1.
           CLOSE F1.
           OPEN INPUT F1.
           MOVE "RED" TO K2.
           READ F1 KEY IS K2.
           DISPLAY R1.
           READ F1 NEXT RECORD.
           DISPLAY R1.
           CLOSE F1.
           STOP RUN.
