       IDENTIFICATION DIVISION.
       PROGRAM-ID. M17-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 X PIC X(4).
       01 N PIC 9(3).
       PROCEDURE DIVISION.
           MOVE ALL "AB" TO X. DISPLAY X.
           MOVE QUOTE TO X. DISPLAY X.
           MOVE ZEROS TO X N. DISPLAY X N.
           MOVE SPACES TO X. DISPLAY "[" X "]".
           MOVE LOW-VALUES TO X.
           IF X < SPACES DISPLAY "LOW".
           MOVE HIGH-VALUES TO X.
           IF X > "zzzz" DISPLAY "HIGH".
           STOP RUN.
