       IDENTIFICATION DIVISION.
       PROGRAM-ID. PROGRA01.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
            SELECT VENTAS-FILE ASSIGN TO VENTAS
            ORGANIZATION IS SEQUENTIAL
            ACCESS MODE IS SEQUENTIAL
            FILE STATUS IS VENTAS-ST.

            SELECT PRODUCTO-FILE ASSIGN TO PRODUCTO
            ORGANIZATION IS INDEXED
            ACCESS MODE IS RANDOM
            RECORD KEY IS PRODUCTO-ID
            FILE STATUS IS PRODUCTO-ST.

       DATA DIVISION.
       FILE SECTION.
       FD VENTAS-FILE BLOCK CONTAINS 0 RECORDS
                  RECORDING MODE IS F
                  DATA RECORD IS VENTAS-REG.
       01 VENTAS-REG.
          05 VENTAS-ID PIC 9(6).
          05 FILLER PIC X.
          05 VENTAS-DC PIC 9(1).
          05 FILLER PIC X.
          05 VENTAS-PRECIO PIC 9(4).9(2).
          05 FILLER PIC X.
          05 VENTAS-VENDIDAS PIC 9(6).
          05 FILLER PIC X.
          05 VENTAS-FECHA.
             10 VENTAS-ANIO PIC 9(4).
             10 FILLER PIC X.
             10 VENTAS-MES PIC 9(2).
             10 FILLER PIC X.
             10 VENTAS-DIA PIC 9(2).
          05 FILLER PIC X(46).

       FD PRODUCTO-FILE
              DATA RECORD IS PRODUCTO-REG.
       01 PRODUCTO-REG.
          05 PRODUCTO-ID PIC X(6).
          05 FILLER PIC X.
          05 PRODUCTO-DC PIC 9(1).
          05 FILLER PIC X.
          05 PRODUCTO-DESC PIC X(20).
          05 FILLER PIC X.
          05 PRODUCTO-PRECIO PIC 9(4).9(2).
          05 FILLER PIC X.
          05 PRODUCTO-STOCK PIC 9(6).
          05 FILLER PIC X.
          05 PRODUCTO-FECHA-CAD.
             10 PRODUCTO-ANIO-CAD PIC 9(4).
             10 FILLER PIC X.
             10 PRODUCTO-MES-CAD PIC 9(2).
             10 FILLER PIC X.
             10 PRODUCTO-DIA-CAD PIC 9(2).
          05 FILLER PIC X.
          05 PRODUCTO-CRITICO PIC 9(6).
          05 FILLER PIC X.
          05 PRODUCTO-FECHA.
             10 PRODUCTO-ANIO PIC 9(4).
             10 FILLER PIC X.
             10 PRODUCTO-MES PIC 9(2).
             10 FILLER PIC X.
             10 PRODUCTO-DIA PIC 9(2).
          05 FILLER PIC X(7).
       WORKING-STORAGE SECTION.
      * FICHEROS
       01 WS-VENTAS.
          05 VENTAS-TMP-ID PIC 9(6) VALUE 0.
          05 VENTAS-OK PIC 9 VALUE 1.
          05 VENTAS-ST PIC 9(2).
       01 WS-PRODUCTOS.
          05 PRODUCTO-ST PIC 9(2).

      * VARS-USO-FICHEROS
       01 FIN-FICHERO PIC 9(2) VALUE 10.
       01 REGISTROS PIC 9(4).
       01 STOCK PIC 9(6).

      * VALIDAR FECHA (DATEOK)
       01 IN-FECHA.
          05 IN-ANIO PIC 9(4).
          05 IN-MES PIC 9(2).
          05 IN-DIA PIC 9(2).
       01 OUT-RESULT PIC 9(1).

      * VARS ACUMULADAS (CORTE DE CONTROL)
       01 WS-VENTAS-REG.
         05 WS-VENTAS-ID PIC 9(6).
         05 FILLER PIC X.
         05 WS-VENTAS-PRECIO PIC 9(4).9(2).
         05 FILLER PIC X.
         05 WS-VENTAS-VENDIDAS PIC 9(6).
         05 FILLER PIC X.
         05 WS-VENTAS-FECHA.
            10 WS-VENTAS-ANIO PIC 9(4).
            10 FILLER PIC X VALUE "-".
            10 WS-VENTAS-MES PIC 9(2).
            10 FILLER PIC X VALUE "-".
            10 WS-VENTAS-DIA PIC 9(2).

       PROCEDURE DIVISION.

      * VALIDACIONES FICHERO VENTAS
           OPEN INPUT VENTAS-FILE.
           PERFORM UNTIL VENTAS-ST = FIN-FICHERO OR VENTAS-OK = 0
                   ADD 1 TO REGISTROS
                   READ VENTAS-FILE NEXT RECORD
                   IF VENTAS-ST = 0

                      IF VENTAS-ID > 0 AND VENTAS-ID >= VENTAS-TMP-ID
                           MOVE VENTAS-ID TO VENTAS-TMP-ID
                      ELSE
                           DISPLAY "ERROR => ID INCORRECTO"
                           PERFORM NO-VALIDO
                      END-IF

                      IF VENTAS-DC = 0 OR VENTAS-DC IS NOT NUMERIC
                         DISPLAY "ERROR => DIGITO DE CONTROL INCORRECTO"
                         PERFORM NO-VALIDO
                      END-IF

                      IF VENTAS-PRECIO(1:4) IS NOT NUMERIC  OR
                         VENTAS-PRECIO(6:2) IS NOT NUMERIC
                            DISPLAY "ERROR => PRECIO INCORRECTO"
                            PERFORM NO-VALIDO
                      END-IF

                      IF VENTAS-VENDIDAS IS NOT NUMERIC
                         DISPLAY "ERROR => UNIDADES VENDIDAS INCORRECTO"
                         PERFORM NO-VALIDO
                      END-IF

                      IF VENTAS-ANIO IS NUMERIC AND
                         VENTAS-MES IS NUMERIC AND
                         VENTAS-DIA IS NUMERIC

                           MOVE  VENTAS-ANIO TO IN-ANIO
                           MOVE  VENTAS-MES TO IN-MES
                           MOVE  VENTAS-DIA TO IN-DIA

                           CALL 'DATEOK' USING IN-FECHA OUT-RESULT
                           ON EXCEPTION
                              DISPLAY "MODULO DATEOK NO ENCONTRADO"
                              PERFORM NO-VALIDO
                           END-CALL

                      ELSE
                         MOVE 1 TO OUT-RESULT
                      END-IF

                      IF OUT-RESULT = 1
                          DISPLAY "ERROR => FECHA INCORRECTA"
                          PERFORM NO-VALIDO
                      END-IF


                   END-IF
           END-PERFORM.
           CLOSE VENTAS-FILE.

      * SI VENTAS ES CORRECTO
           IF VENTAS-OK = 1
              DISPLAY "OK - FICHERO CORRECTO"
              DISPLAY SPACE

              INITIALIZE WS-VENTAS-REG

      * FECHA ACTUAL
              MOVE FUNCTION CURRENT-DATE(1:4) TO WS-VENTAS-ANIO
              MOVE FUNCTION CURRENT-DATE(5:2) TO WS-VENTAS-MES
              MOVE FUNCTION CURRENT-DATE(7:2) TO WS-VENTAS-DIA

      * CORTE DE CONTROL
              OPEN INPUT VENTAS-FILE

              DISPLAY "---------------------------------"
              DISPLAY "ID     PRECIO  UNID.  FECHA"

              PERFORM UNTIL VENTAS-ST = FIN-FICHERO
                 READ VENTAS-FILE NEXT RECORD
                 IF VENTAS-ST = 0

                    EVALUATE TRUE
                      WHEN VENTAS-ID NOT = WS-VENTAS-ID
                          IF WS-VENTAS-ID NOT = 0
                             DISPLAY
                                "ID: " WS-VENTAS-ID SPACE
                                "TOTAL UNIDADES: " WS-VENTAS-VENDIDAS
                             DISPLAY SPACE
                             DISPLAY "---------------------------------"
                             PERFORM CHECHEAR-ID-PRODUCTO
                          END-IF
                          MOVE VENTAS-ID TO WS-VENTAS-ID
                          MOVE VENTAS-PRECIO TO WS-VENTAS-PRECIO
                          MOVE VENTAS-VENDIDAS TO WS-VENTAS-VENDIDAS
                          PERFORM MOSTRAR-REG-VENTAS
                      WHEN VENTAS-ID = WS-VENTAS-ID
                          MOVE VENTAS-PRECIO TO WS-VENTAS-PRECIO
                          ADD VENTAS-VENDIDAS TO WS-VENTAS-VENDIDAS
                          PERFORM MOSTRAR-REG-VENTAS
                    END-EVALUATE

                 END-IF
              END-PERFORM

              IF VENTAS-ST = 0
                DISPLAY WS-VENTAS-REG
              ELSE
                DISPLAY
                     "ID: " WS-VENTAS-ID SPACE
                     "TOTAL UNIDADES: " WS-VENTAS-VENDIDAS
              END-IF

              DISPLAY SPACE
              DISPLAY "---------------------------------"
              PERFORM  CHECHEAR-ID-PRODUCTO

              CLOSE VENTAS-FILE

           ELSE
               DISPLAY "REGISTRO: " REGISTROS
               DISPLAY SPACE
               DISPLAY "ERROR !!! - OPERACION CANCELADA"
           END-IF.

           STOP RUN.

      *---------------------------------------------------------
       NO-VALIDO.
      *---------------------------------------------------------
           MOVE 0 TO VENTAS-OK.

      *---------------------------------------------------------
       CHECHEAR-ID-PRODUCTO.
      *---------------------------------------------------------
           OPEN I-O PRODUCTO-FILE.
           MOVE WS-VENTAS-ID TO PRODUCTO-ID.
           READ PRODUCTO-FILE
                KEY IS PRODUCTO-ID
                INVALID KEY
                    DISPLAY
                    "ALERTA !!! => "
                    "ID: " WS-VENTAS-ID " INEXISTENTE."
                    " UNIDADES VENDIDAS: " WS-VENTAS-VENDIDAS
                    DISPLAY "---------------------------------"
                    DISPLAY SPACE
                NOT INVALID KEY
                    COMPUTE STOCK =
                            PRODUCTO-STOCK - WS-VENTAS-VENDIDAS

                    MOVE WS-VENTAS-PRECIO TO PRODUCTO-PRECIO
                    MOVE STOCK TO PRODUCTO-STOCK
                    MOVE WS-VENTAS-FECHA TO PRODUCTO-FECHA
                    DISPLAY SPACE

                    REWRITE PRODUCTO-REG
           END-READ.
           CLOSE PRODUCTO-FILE.

      *---------------------------------------------------------
       MOSTRAR-REG-VENTAS.
      *---------------------------------------------------------
           DISPLAY VENTAS-ID " " VENTAS-PRECIO " "
                   VENTAS-VENDIDAS " " WS-VENTAS-FECHA.

       END PROGRAM PROGRA01.
