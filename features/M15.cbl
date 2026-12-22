       IDENTIFICATION DIVISION.
       PROGRAM-ID. M15-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 E PIC X OCCURS 9 INDEXED BY IX.
       01 N PIC 9.
       PROCEDURE DIVISION.
           SET IX TO 5.
           SET IX UP BY 3.
           SET IX DOWN BY 1.
           SET N TO IX.
           DISPLAY N.
           STOP RUN.
