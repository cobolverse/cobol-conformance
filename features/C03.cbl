       IDENTIFICATION DIVISION.
       PROGRAM-ID. C03-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9.
       PROCEDURE DIVISION.
           PERFORM VARYING A FROM 1 BY 1 UNTIL A > 4
               EVALUATE A
                   WHEN 1 DISPLAY "ONE"
                   WHEN 2
                   WHEN 3 DISPLAY "TWO OR THREE"
                   WHEN OTHER DISPLAY "OTHER"
               END-EVALUATE
           END-PERFORM.
           STOP RUN.
