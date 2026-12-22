       IDENTIFICATION DIVISION.
       PROGRAM-ID. M14-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 S PIC X VALUE "A".
          88 S-B VALUE "B".
          88 S-D VALUE "D".
       PROCEDURE DIVISION.
           SET S-B TO TRUE.
           DISPLAY S.
           SET S-D TO TRUE.
           DISPLAY S.
           STOP RUN.
