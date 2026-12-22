       IDENTIFICATION DIVISION.
       PROGRAM-ID. C18-PROBE.
       PROCEDURE DIVISION.
       MAIN-PARA.
           PERFORM P1 THRU P1-EXIT.
           DISPLAY "BACK".
           STOP RUN.
       P1.
           DISPLAY "P1".
           GO TO P1-EXIT.
       P1-REST.
           DISPLAY "SKIPPED".
       P1-EXIT.
           EXIT.
