       IDENTIFICATION DIVISION.
       PROGRAM-ID. P05-PROBE.
       PROCEDURE DIVISION.
       MAIN SECTION.
       M1.
           DISPLAY "M1".
           GO TO LAST-ONE.
       WORK SECTION.
       W1.
           DISPLAY "SKIPPED".
       WRAP-UP SECTION.
       LAST-ONE.
           DISPLAY "LAST".
           STOP RUN.
