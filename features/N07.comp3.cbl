       IDENTIFICATION DIVISION.
       PROGRAM-ID. N07-COMP3.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G.
          05 P PIC 9(5) COMP-3 VALUE 12345.
          05 X PIC X VALUE "X".
       01 R REDEFINES G.
          05 R1 PIC X(3).
          05 R2 PIC X.
       PROCEDURE DIVISION.
           DISPLAY P " " R2.
           STOP RUN.
