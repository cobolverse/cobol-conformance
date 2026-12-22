       IDENTIFICATION DIVISION.
       PROGRAM-ID. D01-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 REC.
          05 PART-A.
             49 A1 PIC X(2) VALUE "AB".
             49 A2 PIC 9(2) VALUE 12.
          05 PART-B PIC X(3) VALUE "XYZ".
       01 REC2 PIC X(7).
       PROCEDURE DIVISION.
           MOVE REC TO REC2.
           DISPLAY REC2 " " PART-A.
           STOP RUN.
