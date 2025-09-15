       IDENTIFICATION DIVISION.
       PROGRAM-ID. DCONTROL.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

       DATA DIVISION.
       FILE SECTION.
       WORKING-STORAGE SECTION.
       01 ITEMS PIC 9.
       01 DIGITO PIC 9.
       01 I PIC 9.
       01 SUMA PIC 9(2).
       01 MODULUS PIC 9(2).
       LINKAGE SECTION.
       01 IN-NUMERO PIC 9(6).
       01 OUT-RESULT PIC 9(2).

      *------------------------------------------------------
      * DIGITO CONTROL BASE 10
      *-----------------------------------------------------
       PROCEDURE DIVISION USING IN-NUMERO OUT-RESULT.

           MOVE 6 TO ITEMS.
           MOVE 0 TO SUMA.

           PERFORM VARYING I FROM 1 BY 1 UNTIL I > ITEMS
                        MOVE IN-NUMERO(I:1) TO DIGITO
                        ADD DIGITO TO SUMA
           END-PERFORM.

           DIVIDE SUMA BY 10 GIVING OUT-RESULT REMAINDER MODULUS.
           COMPUTE OUT-RESULT = 10 - MODULUS.

           GOBACK.

       END PROGRAM DCONTROL.
