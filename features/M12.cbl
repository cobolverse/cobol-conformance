       IDENTIFICATION DIVISION.
       PROGRAM-ID. M12-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G.
          05 A PIC X(2) VALUE "AB".
          05 B PIC 9(2) VALUE 12.
          05 C PIC 9(2) COMP-3 VALUE 34.
       PROCEDURE DIVISION.
           INITIALIZE G.
           DISPLAY "[" A "][" B "][" C "]".
           STOP RUN.
