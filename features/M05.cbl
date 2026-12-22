       IDENTIFICATION DIVISION.
       PROGRAM-ID. M05-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(5)V99 COMP-3 VALUE 1234.5.
       01 E1 PIC ZZ,ZZ9.9.
       01 E2 PIC 9(3).
       01 E3 PIC ZZZ.
       PROCEDURE DIVISION.
           MOVE A TO E1.
           MOVE 7 TO E3.
           DISPLAY "[" E1 "][" E3 "]".
           MOVE ZERO TO E3.
           DISPLAY "[" E3 "]".
           STOP RUN.
