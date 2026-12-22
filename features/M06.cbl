       IDENTIFICATION DIVISION.
       PROGRAM-ID. M06-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 E PIC ZZ,ZZ9.99-.
       01 N PIC S9(5)V99.
       01 F PIC -9(5).99.
       PROCEDURE DIVISION.
           MOVE -1234.5 TO E.
           MOVE E TO N.
           SUBTRACT 1 FROM N.
           MOVE N TO F.
           DISPLAY F.
           STOP RUN.
