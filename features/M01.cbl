       IDENTIFICATION DIVISION.
       PROGRAM-ID. M01-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC X(3) VALUE "ABC".
       01 B PIC X(5).
       01 C PIC X(2).
       01 N PIC 9(4)V99 VALUE 1234.56.
       01 M PIC 9(2)V9.
       01 O PIC 9(6)V999.
       PROCEDURE DIVISION.
           MOVE A TO B C.
           MOVE N TO M O.
           DISPLAY "[" B "][" C "][" M "][" O "]".
           STOP RUN.
