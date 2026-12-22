       IDENTIFICATION DIVISION.
       PROGRAM-ID. T09-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 S PIC X(6) VALUE "abcxyz".
       PROCEDURE DIVISION.
           INSPECT S CONVERTING "abc" TO "ABC".
           DISPLAY S.
           INSPECT S CONVERTING "Axz" TO "xA-".
           DISPLAY S.
           STOP RUN.
