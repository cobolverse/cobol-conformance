       IDENTIFICATION DIVISION.
       PROGRAM-ID. T04-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 S PIC X(8) VALUE "AB,C,,DE".
       01 P1 PIC X(3).
       01 P2 PIC X(3).
       01 P3 PIC X(3).
       01 P4 PIC X(3).
       PROCEDURE DIVISION.
           UNSTRING S DELIMITED BY "," INTO P1 P2 P3 P4.
           DISPLAY "[" P1 "][" P2 "][" P3 "][" P4 "]".
           STOP RUN.
