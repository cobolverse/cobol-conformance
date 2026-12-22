       IDENTIFICATION DIVISION.
       PROGRAM-ID. D09-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 E PIC 9(2) OCCURS 5 TIMES.
       01 I PIC 9.
       PROCEDURE DIVISION.
           PERFORM VARYING I FROM 1 BY 1 UNTIL I > 5
               COMPUTE E(I) = I * I
           END-PERFORM.
           DISPLAY E(1) E(2) E(3) E(4) E(5).
           STOP RUN.
