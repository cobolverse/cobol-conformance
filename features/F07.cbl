       IDENTIFICATION DIVISION.
       PROGRAM-ID. F07-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "probe.rel"
               ORGANIZATION IS RELATIVE ACCESS MODE IS SEQUENTIAL.
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1 PIC X(3).
       WORKING-STORAGE SECTION.
       01 EOF PIC X VALUE "N".
       PROCEDURE DIVISION.
           OPEN OUTPUT F1.
           MOVE "ONE" TO R1. WRITE R1.
           MOVE "TWO" TO R1. WRITE R1.
           CLOSE F1.
           OPEN INPUT F1.
           PERFORM UNTIL EOF = "Y"
               READ F1 AT END MOVE "Y" TO EOF
                   NOT AT END DISPLAY R1
               END-READ
           END-PERFORM.
           CLOSE F1.
           STOP RUN.
