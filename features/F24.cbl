       IDENTIFICATION DIVISION.
       PROGRAM-ID. F24-PROBE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT S1 ASSIGN TO "sort.tmp".
       DATA DIVISION.
       FILE SECTION.
       SD S1.
       01 SR.
          05 SK PIC 9(2).
          05 SV PIC X.
       WORKING-STORAGE SECTION.
       01 EOF PIC X VALUE "N".
       PROCEDURE DIVISION.
       MAIN SECTION.
       M1.
           SORT S1 ON DESCENDING KEY SK
               INPUT PROCEDURE IS FEED
               OUTPUT PROCEDURE IS SHOW.
           STOP RUN.
       FEED SECTION.
       FD1.
           MOVE "10A" TO SR. RELEASE SR.
           MOVE "30C" TO SR. RELEASE SR.
           MOVE "20B" TO SR. RELEASE SR.
       SHOW SECTION.
       SH1.
           PERFORM UNTIL EOF = "Y"
               RETURN S1 AT END MOVE "Y" TO EOF
                   NOT AT END DISPLAY SR
               END-RETURN
           END-PERFORM.
