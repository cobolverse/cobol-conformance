       IDENTIFICATION DIVISION.
       PROGRAM-ID. C10-PROBE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 I PIC S99.
       01 N PIC 99.
       PROCEDURE DIVISION.
       MAIN-PARA.
           PERFORM VARYING I FROM 5 BY -2 UNTIL I < 0
               MOVE I TO N
               DISPLAY N
           END-PERFORM.
           IF I = -1 DISPLAY "ENDED AT -1".
           PERFORM SHOW VARYING I FROM 1 BY 1 UNTIL I > 2.
           STOP RUN.
       SHOW.
           MOVE I TO N.
           DISPLAY "SHOW " N.
