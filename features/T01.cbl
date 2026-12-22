       IDENTIFICATION DIVISION.
       PROGRAM-ID. T01-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC X(6) VALUE "AB CD ".
       01 R PIC X(12) VALUE ALL "*".
       PROCEDURE DIVISION.
           STRING A DELIMITED BY SPACE
                  "/" DELIMITED BY SIZE
                  A DELIMITED BY SIZE
                  INTO R.
           DISPLAY "[" R "]".
           STOP RUN.
