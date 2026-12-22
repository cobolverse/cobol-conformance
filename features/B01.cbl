       IDENTIFICATION DIVISION.
       PROGRAM-ID. B01-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 E PIC X(2) OCCURS 4 INDEXED BY IX.
       01 N PIC 9.
       PROCEDURE DIVISION.
           MOVE "AABBCCDD" TO T.
           SET IX TO 1.
           SEARCH E AT END DISPLAY "NONE"
               WHEN E(IX) = "CC" SET N TO IX DISPLAY "AT " N
           END-SEARCH.
           SET IX TO 4.
           SEARCH E AT END DISPLAY "NONE"
               WHEN E(IX) = "CC" DISPLAY "WRONG"
           END-SEARCH.
           STOP RUN.
