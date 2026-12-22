       IDENTIFICATION DIVISION.
       PROGRAM-ID. F12-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT F1 ASSIGN TO "probe.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
       DATA DIVISION.
       FILE SECTION.
       FD F1.
       01 R1 PIC X(5).
       WORKING-STORAGE SECTION.
       01 W PIC X(7).
       01 I PIC 9.
       PROCEDURE DIVISION.
           OPEN OUTPUT F1. MOVE "FIRST" TO R1. WRITE R1. CLOSE F1.
           OPEN INPUT F1.
           PERFORM 2 TIMES
               READ F1 INTO W
                   AT END DISPLAY "END"
                   NOT AT END DISPLAY "[" W "]"
               END-READ
           END-PERFORM.
           CLOSE F1.
           STOP RUN.
