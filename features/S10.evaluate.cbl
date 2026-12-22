       >>DEFINE FLAVOR AS 2
       IDENTIFICATION DIVISION.
       PROGRAM-ID. S10-EVALUATE.
       PROCEDURE DIVISION.
       >>EVALUATE FLAVOR
       >>WHEN 1
           DISPLAY "ONE".
       >>WHEN 2
           DISPLAY "TWO".
       >>WHEN OTHER
           DISPLAY "OTHER".
       >>END-EVALUATE
           STOP RUN.
