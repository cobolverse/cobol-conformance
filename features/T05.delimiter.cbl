       IDENTIFICATION DIVISION.
       PROGRAM-ID. T05-DELIMITER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 S PIC X(5) VALUE "AB;CD".
       01 P1 PIC X(2).
       01 D1 PIC X.
       01 P2 PIC X(2).
       01 D2 PIC X.
       PROCEDURE DIVISION.
           UNSTRING S DELIMITED BY ";"
               INTO P1 DELIMITER IN D1 P2 DELIMITER IN D2.
           DISPLAY "[" P1 "][" D1 "][" P2 "][" D2 "]".
           STOP RUN.
