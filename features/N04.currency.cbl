       IDENTIFICATION DIVISION.
       PROGRAM-ID. N04-CURRENCY.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 E PIC $$$,$$9.99.
       PROCEDURE DIVISION.
           MOVE 1234.5 TO E.
           DISPLAY "[" E "]".
           MOVE 5 TO E.
           DISPLAY "[" E "]".
           STOP RUN.
