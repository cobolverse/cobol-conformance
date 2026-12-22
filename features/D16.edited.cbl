       IDENTIFICATION DIVISION.
       PROGRAM-ID. D16-EDITED.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 E PIC ZZ9.99 BLANK WHEN ZERO.
       PROCEDURE DIVISION.
           MOVE 0 TO E.
           DISPLAY "[" E "]".
           MOVE 5 TO E.
           DISPLAY "[" E "]".
           STOP RUN.
