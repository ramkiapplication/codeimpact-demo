      *=============================================================
      * PROGRAM ID  : SAM133V
      * DESCRIPTION : VALIDATE ID TYPE AND COUNTRY
      *=============================================================

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAM133V.
       DATA DIVISION.
       LINKAGE SECTION.
       01 LS-REC PIC X(66).
       PROCEDURE DIVISION USING LS-REC.
       0001-MAIN.
           PERFORM 1000-CHECK-ID.
           GOBACK.
       1000-CHECK-ID.
           IF LS-REC = SPACES
              MOVE SPACES TO LS-REC
           END-IF.
