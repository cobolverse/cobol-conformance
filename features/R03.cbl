       IDENTIFICATION DIVISION.
       PROGRAM-ID. R03-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 P USAGE POINTER.
       01 X PIC X(5) VALUE "HELLO".
       LINKAGE SECTION.
       01 L.
          05 L1 PIC X(2).
          05 L2 PIC X(3).
       PROCEDURE DIVISION.
           SET P TO ADDRESS OF X.
           SET ADDRESS OF L TO P.
           DISPLAY L1 "/" L2.
           STOP RUN.
