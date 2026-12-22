       IDENTIFICATION DIVISION.
       PROGRAM-ID. D13-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 T.
          05 E OCCURS 4 TIMES ASCENDING KEY IS K INDEXED BY IX.
             10 K PIC 9(2).
       01 N PIC 9.
       PROCEDURE DIVISION.
           SET IX TO 1.
           MOVE 10 TO K(IX).
           SET IX UP BY 2.
           MOVE 30 TO K(IX).
           MOVE 20 TO K(IX - 1).
           SET N TO IX.
           DISPLAY N " " K(1) K(2) K(3).
           STOP RUN.
