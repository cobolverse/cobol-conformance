       IDENTIFICATION DIVISION.
       PROGRAM-ID. M03-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G1.
          05 A PIC 9(2) VALUE 12.
          05 B PIC X(3) VALUE "XYZ".
       01 G2.
          05 C PIC X(4).
          05 D PIC X(3).
       PROCEDURE DIVISION.
           MOVE G1 TO G2.
           DISPLAY "[" C "][" D "]".
           MOVE SPACES TO G2.
           DISPLAY "[" G2 "]".
           STOP RUN.
