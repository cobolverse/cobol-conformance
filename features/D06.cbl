       IDENTIFICATION DIVISION.
       PROGRAM-ID. D06-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 REC.
          05 A PIC X(2) VALUE "AB".
          05 B PIC X(2) VALUE "CD".
          05 C PIC X(2) VALUE "EF".
          66 BC RENAMES B THRU C.
       PROCEDURE DIVISION.
           DISPLAY BC.
           MOVE "WXYZ" TO BC.
           DISPLAY REC.
           STOP RUN.
