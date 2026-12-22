       IDENTIFICATION DIVISION.
       PROGRAM-ID. A02-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 A PIC 9(3) VALUE 10.
       01 B PIC 9(3) VALUE 3.
       01 C PIC 9(3).
       PROCEDURE DIVISION.
           ADD A B GIVING C.
           DISPLAY C.
           SUBTRACT B FROM A GIVING C.
           DISPLAY C.
           MULTIPLY A BY B GIVING C.
           DISPLAY C " " A " " B.
           STOP RUN.
