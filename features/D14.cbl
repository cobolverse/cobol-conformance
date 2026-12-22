       IDENTIFICATION DIVISION.
       PROGRAM-ID. D14-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G.
          05 FILLER PIC X VALUE "[".
          05 A PIC X(2) VALUE "OK".
          05 FILLER PIC X VALUE "]".
          05 PIC X VALUE "!".
       PROCEDURE DIVISION.
           DISPLAY G.
           STOP RUN.
