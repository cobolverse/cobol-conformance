       IDENTIFICATION DIVISION.
       PROGRAM-ID. M18-Z.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G.
          05 X PIC X(3).
          05 Y PIC X VALUE "*".
       PROCEDURE DIVISION.
           MOVE Z"ABC" TO G.
           IF Y = LOW-VALUE DISPLAY X.
           STOP RUN.
