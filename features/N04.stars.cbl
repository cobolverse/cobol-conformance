       IDENTIFICATION DIVISION.
       PROGRAM-ID. N04-STARS.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 E PIC **,***.99.
       PROCEDURE DIVISION.
           MOVE 1234.5 TO E.
           DISPLAY "[" E "]".
           MOVE 0.5 TO E.
           DISPLAY "[" E "]".
           STOP RUN.
