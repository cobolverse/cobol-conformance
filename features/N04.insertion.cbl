       IDENTIFICATION DIVISION.
       PROGRAM-ID. N04-INSERTION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC S9(4)V99 VALUE -12.5.
       01 E1 PIC ZZZ9.99CR.
       01 E2 PIC ZZZ9.99DB.
       01 E3 PIC 99/99/99.
       01 E4 PIC 9B9B9.
       01 E5 PIC 9900.
       PROCEDURE DIVISION.
           MOVE A TO E1 E2.
           MOVE 123199 TO E3.
           MOVE 123 TO E4.
           MOVE 12 TO E5.
           DISPLAY "[" E1 "][" E2 "][" E3 "][" E4 "][" E5 "]".
           MOVE 12.5 TO E1.
           DISPLAY "[" E1 "]".
           STOP RUN.
