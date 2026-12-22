       IDENTIFICATION DIVISION.
       PROGRAM-ID. K01-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9 VALUE 3.
       01 B PIC S9 VALUE -4.
       01 X PIC X(2) VALUE "AB".
       PROCEDURE DIVISION.
           IF A > B DISPLAY "1".
           IF B IS LESS THAN A DISPLAY "2".
           IF A >= 3 DISPLAY "3".
           IF A IS GREATER THAN OR EQUAL TO 4 DISPLAY "WRONG".
           IF A NOT = B DISPLAY "4".
           IF X IS EQUAL TO "AB   " DISPLAY "5".
           IF X < "B" DISPLAY "6".
           STOP RUN.
