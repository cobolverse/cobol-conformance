       IDENTIFICATION DIVISION.
       PROGRAM-ID. M13-VALUE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 G.
          05 A PIC X(2) VALUE "AB".
          05 B PIC 9(2) VALUE 12.
          05 FILLER PIC X VALUE "F".
       PROCEDURE DIVISION.
           INITIALIZE G WITH FILLER.
           DISPLAY "[" G "]".
           INITIALIZE G ALL TO VALUE.
           DISPLAY "[" A B "]".
           STOP RUN.
