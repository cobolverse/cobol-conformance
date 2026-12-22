       IDENTIFICATION DIVISION.
       PROGRAM-ID. C18-PARAGRAPH.
       PROCEDURE DIVISION.
       MAIN SECTION.
       M1.
           PERFORM WORK.
           STOP RUN.
       WORK SECTION.
       W1.
           DISPLAY "W1".
           EXIT PARAGRAPH.
           DISPLAY "SKIPPED".
       W2.
           DISPLAY "W2".
           EXIT SECTION.
       W3.
           DISPLAY "SKIPPED TOO".
