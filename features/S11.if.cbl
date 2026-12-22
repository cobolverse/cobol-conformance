      $SET CONSTANT FLAVOR(2)
       IDENTIFICATION DIVISION.
       PROGRAM-ID. S11-IF.
       PROCEDURE DIVISION.
      $IF FLAVOR = 2
           DISPLAY "TWO".
      $ELSE
           DISPLAY "OTHER".
      $END
           STOP RUN.
