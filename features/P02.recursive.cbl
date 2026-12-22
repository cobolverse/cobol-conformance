       IDENTIFICATION DIVISION.
       PROGRAM-ID. P02-RECURSIVE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 N PIC 9(4) VALUE 5.
       01 R PIC 9(4) VALUE 0.
       PROCEDURE DIVISION.
           CALL "P02FACT" USING N R.
           DISPLAY R.
           STOP RUN.
       END PROGRAM P02-RECURSIVE.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. P02FACT IS RECURSIVE.
       DATA DIVISION.
       LOCAL-STORAGE SECTION.
       01 M PIC 9(4).
       01 S PIC 9(4).
       LINKAGE SECTION.
       01 N PIC 9(4).
       01 R PIC 9(4).
       PROCEDURE DIVISION USING N R.
           IF N < 2
               MOVE 1 TO R
           ELSE
               COMPUTE M = N - 1
               CALL "P02FACT" USING M S
               COMPUTE R = N * S
           END-IF.
           GOBACK.
       END PROGRAM P02FACT.
