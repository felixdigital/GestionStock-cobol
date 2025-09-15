       IDENTIFICATION DIVISION.
       PROGRAM-ID. DATEOK.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 VARS-BISIESTO.
          05 BISIESTO PIC X(1) VALUE "F".
          05 MOD4 PIC 9(4).
          05 MOD100 PIC 9(4).
          05 MOD400 PIC 9(4).
          05 TRASH PIC 9(4).
       LINKAGE SECTION.
       01 IN-FECHA.
          05 ANIO PIC 9(4).
          05 MES PIC 9(2).
          05 DIA PIC 9(2).
       01 OUT-RESULT PIC 9(1).

       PROCEDURE DIVISION USING IN-FECHA OUT-RESULT.

           IF IN-FECHA IS NUMERIC

             EVALUATE TRUE
               WHEN (MES = 1 OR MES = 3 OR MES = 5 OR MES = 7
                    OR MES = 8 OR MES = 10 OR MES = 12)
                    AND (DIA >= 1 AND DIA <= 31)
                        PERFORM FECHA-VALIDA
               WHEN (MES = 4 OR MES = 6 OR MES = 9 OR MES = 11)
                     AND (DIA >= 1 AND DIA <= 30)
                        PERFORM FECHA-VALIDA
               WHEN (MES = 2)
                     IF DIA >= 1 AND DIA <= 28
                        PERFORM FECHA-VALIDA
                     ELSE
                        PERFORM CALCULAR-BISIESTO
                        IF BISIESTO = "T"
                           PERFORM FECHA-VALIDA
                        ELSE
                           PERFORM FECHA-NO-VALIDA
                        END-IF
                     END-IF
               WHEN OTHER
                     PERFORM FECHA-NO-VALIDA
             END-EVALUATE
           ELSE
               PERFORM FECHA-NO-VALIDA
           END-IF.

           GOBACK.

      *---------------------------------------------------------
       CALCULAR-BISIESTO.
      *---------------------------------------------------------
           DIVIDE ANIO BY 4 GIVING TRASH REMAINDER MOD4.
           DIVIDE ANIO BY 100 GIVING TRASH REMAINDER MOD100.
           DIVIDE ANIO BY 400 GIVING TRASH REMAINDER MOD400.

           IF DIA = 29 AND MOD4 = 0 AND (MOD100 NOT = 0 OR MOD400 = 0)
              MOVE "T" TO BISIESTO
           ELSE
             MOVE "F" TO BISIESTO
           END-IF.

      *---------------------------------------------------------
       FECHA-VALIDA.
      *---------------------------------------------------------
           MOVE 0 TO OUT-RESULT.

      *---------------------------------------------------------
       FECHA-NO-VALIDA.
      *---------------------------------------------------------
             MOVE 1 TO OUT-RESULT.

       END PROGRAM DATEOK.
