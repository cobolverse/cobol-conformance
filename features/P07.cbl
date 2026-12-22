       IDENTIFICATION DIVISION.
       PROGRAM-ID. P07-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 REC.
          05 A PIC 9(3) VALUE 5.
          05 B PIC X(3) VALUE "ABC".
       01 T PIC 9(3) VALUE 0.
       PROCEDURE DIVISION.
           CALL "P07SUB" USING REC T.
           DISPLAY A " " B " " T.
           STOP RUN.
       END PROGRAM P07-PROBE.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. P07SUB.
       DATA DIVISION.
       LINKAGE SECTION.
       01 L-REC.
          05 L-A PIC 9(3).
          05 L-B PIC X(3).
       01 L-T PIC 9(3).
       PROCEDURE DIVISION USING L-REC L-T.
           COMPUTE L-T = L-A * 2.
           MOVE "XYZ" TO L-B.
           EXIT PROGRAM.
       END PROGRAM P07SUB.
