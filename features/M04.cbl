       IDENTIFICATION DIVISION.
       PROGRAM-ID. M04-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G1.
          05 A PIC 9(2) VALUE 12.
          05 B PIC X(3) VALUE "XYZ".
          05 C PIC X VALUE "C".
       01 G2.
          05 B PIC X(4).
          05 Z PIC X VALUE "Z".
          05 A PIC 9(3).
       PROCEDURE DIVISION.
           MOVE CORRESPONDING G1 TO G2.
           DISPLAY G2.
           STOP RUN.
