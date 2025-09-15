       IDENTIFICATION DIVISION.
       PROGRAM-ID. ADDDAYS.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 DAYS PIC 9(9).
       LINKAGE SECTION.
       01 IN-DATE PIC 9(8).
       01 IN-ADD-DAYS PIC 9(4).
       01 OUT-DATE PIC 9(8).

      *-------------------------------------------------------
      * SUMA DIAS A UNA FECHA
      *------------------------------------------------------
       PROCEDURE DIVISION USING IN-DATE IN-ADD-DAYS OUT-DATE.

           COMPUTE DAYS = FUNCTION INTEGER-OF-DATE(IN-DATE).
           ADD IN-ADD-DAYS TO DAYS.
           COMPUTE OUT-DATE = FUNCTION DATE-OF-INTEGER(DAYS).

           GOBACK.

       END PROGRAM ADDDAYS.
