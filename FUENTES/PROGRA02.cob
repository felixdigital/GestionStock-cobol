       IDENTIFICATION DIVISION.
       PROGRAM-ID. PROGRA02.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
            SELECT PRODUCTO-FILE ASSIGN TO PRODUCTO
            ORGANIZATION IS INDEXED
            ACCESS MODE IS SEQUENTIAL
            RECORD KEY IS PRODUCTO-ID
            FILE STATUS IS PRODUCTO-ST.

       DATA DIVISION.
       FILE SECTION.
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
       01 WS-PRODUCTOS.
          05 PRODUCTO-ST PIC 9(2).

      * VARS-USO-FICHEROS
       01 FIN-FICHERO PIC 9(2) VALUE 10.

      * VARS-FECHA
       01 FECHA-ACTUAL PIC 9(8).
       01 IN-DAYS PIC 9(4) VALUE 30.
       01 OUT-FECHA-VENC PIC 9(8).
       01 FECHA-CAD PIC 9(8).

      * FLAG
       01 ALERTA PIC 9(1).

       PROCEDURE DIVISION.

           MOVE FUNCTION CURRENT-DATE(1:8) TO FECHA-ACTUAL.

           CALL 'ADDDAYS' USING FECHA-ACTUAL IN-DAYS OUT-FECHA-VENC
                 ON EXCEPTION
                    DISPLAY " ERROR !!! MODULO ADDDAYS NO ENCONTRADO"
                    PERFORM FINALIZAR
           END-CALL.

           OPEN INPUT PRODUCTO-FILE.

           DISPLAY "INFORME DE INCIDENCIAS:"

           DISPLAY FUNCTION CURRENT-DATE(1:4) "-"
                   FUNCTION CURRENT-DATE(5:2) "-"
                   FUNCTION CURRENT-DATE(7:2)
           DISPLAY SPACE

           PERFORM UNTIL PRODUCTO-ST = FIN-FICHERO
               MOVE 0 TO ALERTA
               READ PRODUCTO-FILE NEXT RECORD
                   AT END
                      DISPLAY "FIN REPORTE"
                   NOT AT END
                      STRING
                       PRODUCTO-ANIO-CAD DELIMITED BY SIZE
                       PRODUCTO-MES-CAD DELIMITED BY SIZE
                       PRODUCTO-DIA-CAD DELIMITED BY SIZE
                       INTO FECHA-CAD
                      END-STRING

                      IF PRODUCTO-STOCK <= PRODUCTO-CRITICO
                         DISPLAY "ALERTA !!! => "
                         "ID: " PRODUCTO-ID SPACE
                         "BAJO STOCK MINIMO: " PRODUCTO-STOCK SPACE
                         "STOCK CRITICO: " PRODUCTO-CRITICO
                         MOVE 1 TO ALERTA
                      END-IF

                      IF  OUT-FECHA-VENC >= FECHA-CAD
                          DISPLAY "ALERTA !!! => "
                          "ID: " PRODUCTO-ID SPACE
                          "CADUCA EN MENOS 30 DIAS, FECHA: "
                           PRODUCTO-FECHA-CAD
                           MOVE 1 TO ALERTA
                      END-IF

                      IF ALERTA = 1
                         DISPLAY SPACE
                      END-IF

               END-READ
           END-PERFORM.

           CLOSE PRODUCTO-FILE.

           PERFORM FINALIZAR.

      *-----------------------------------------------------
       FINALIZAR.
      *------------------------------------------------------
           STOP RUN.

       END PROGRAM PROGRA02.
