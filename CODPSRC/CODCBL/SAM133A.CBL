      *=============================================================
      * PROGRAM ID  : SAM133A
      * DESCRIPTION : WRITE ONE AUDIT RECORD
      *=============================================================

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAM133A.
       DATA DIVISION.
       LINKAGE SECTION.
       01 LS-CUSNO PIC X(10).
       01 LS-USER  PIC X(10).
       PROCEDURE DIVISION USING LS-CUSNO LS-USER.
       0001-MAIN.
           EXEC SQL
               INSERT INTO CUSAUDP (CUSNO, USRID)
                 VALUES (:LS-CUSNO, :LS-USER)
           END-EXEC.
           GOBACK.
