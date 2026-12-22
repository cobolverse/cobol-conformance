       IDENTIFICATION DIVISION.
       PROGRAM-ID. D08-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 D.
          05 D8 PIC 9(8) VALUE 20261213.
          05 DP REDEFINES D8.
             10 YY PIC 9(4).
             10 MM PIC 99.
             10 DD PIC 99.
       PROCEDURE DIVISION.
           DISPLAY YY "-" MM "-" DD.
           MOVE 99 TO DD.
           DISPLAY D8.
           STOP RUN.
