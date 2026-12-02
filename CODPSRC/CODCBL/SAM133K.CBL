      *=============================================================
      * PROGRAM ID  : SAM133K
      * DESCRIPTION : KNOW-YOUR-CUSTOMER CHECK (NEW)
      *=============================================================

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAM133K.
       DATA DIVISION.
       LINKAGE SECTION.
       01 LS-REC PIC X(116).
       PROCEDURE DIVISION USING LS-REC.
       0001-MAIN.
           PERFORM 1000-CHECK-KYC.
           GOBACK.
       1000-CHECK-KYC.
           CALL "SAM133Q" USING LS-REC
           END-CALL.
