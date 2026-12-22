       IDENTIFICATION DIVISION.
       PROGRAM-ID. B03-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 E OCCURS 4.
             10 K PIC 9.
             10 V PIC X.
       PROCEDURE DIVISION.
           MOVE "3C1A4D2B" TO T.
           SORT E ON ASCENDING KEY K.
           DISPLAY T.
           SORT E ON DESCENDING KEY V.
           DISPLAY T.
           STOP RUN.
