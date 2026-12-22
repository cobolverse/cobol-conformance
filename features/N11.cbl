       IDENTIFICATION DIVISION.
       PROGRAM-ID. N11-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 E PIC X OCCURS 5 INDEXED BY IX.
       01 SAVED USAGE INDEX.
       01 N PIC 9.
       PROCEDURE DIVISION.
           SET IX TO 3.
           SET SAVED TO IX.
           SET IX TO 1.
           SET IX TO SAVED.
           SET N TO IX.
           DISPLAY N.
           STOP RUN.
