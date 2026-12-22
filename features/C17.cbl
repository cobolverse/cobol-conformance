       IDENTIFICATION DIVISION.
       PROGRAM-ID. C17-PROBE.
       PROCEDURE DIVISION.
       MAIN-PARA.
           ALTER SWITCH-PARA TO PROCEED TO P2.
       SWITCH-PARA.
           GO TO P1.
       P1.
           DISPLAY "P1".
           STOP RUN.
       P2.
           DISPLAY "P2".
