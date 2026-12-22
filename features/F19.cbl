       IDENTIFICATION DIVISION.
       PROGRAM-ID. F19-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "probe.idx"
               ORGANIZATION IS INDEXED ACCESS MODE IS RANDOM
               RECORD KEY IS K1
               LOCK MODE IS MANUAL
               SHARING WITH ALL OTHER.
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1.
          05 K1 PIC 9(2).
          05 V1 PIC X(3).
       PROCEDURE DIVISION.
           OPEN OUTPUT F1. MOVE "10ONE" TO R1. WRITE R1. CLOSE F1.
           OPEN I-O F1.
           MOVE 10 TO K1.
           READ F1 WITH LOCK.
           DISPLAY V1.
           UNLOCK F1.
           CLOSE F1.
           STOP RUN.
