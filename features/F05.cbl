       IDENTIFICATION DIVISION.
       PROGRAM-ID. F05-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "probe.idx"
               ORGANIZATION IS INDEXED ACCESS MODE IS SEQUENTIAL
               RECORD KEY IS K1.
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1.
          05 K1 PIC 9(2).
          05 V1 PIC X(3).
       WORKING-STORAGE SECTION.
       01 EOF PIC X VALUE "N".
       PROCEDURE DIVISION.
           OPEN OUTPUT F1.
           MOVE 10 TO K1. MOVE "ONE" TO V1. WRITE R1.
           MOVE 20 TO K1. MOVE "TWO" TO V1. WRITE R1.
           CLOSE F1.
           OPEN INPUT F1.
           PERFORM UNTIL EOF = "Y"
               READ F1 AT END MOVE "Y" TO EOF
                   NOT AT END DISPLAY K1 V1
               END-READ
           END-PERFORM.
           CLOSE F1.
           STOP RUN.
