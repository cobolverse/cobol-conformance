       IDENTIFICATION DIVISION.
       PROGRAM-ID. D18-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 REC.
          05 A PIC X VALUE "A".
          05 B PIC S9(8) BINARY SYNCHRONIZED VALUE 1234.
          05 C PIC X VALUE "C".
       01 N PIC 9(5).
       PROCEDURE DIVISION.
           ADD 1 TO B.
           MOVE B TO N.
           DISPLAY A N C.
           STOP RUN.
