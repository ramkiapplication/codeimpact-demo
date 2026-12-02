      *=============================================================
      * PROGRAM ID  : SAM133P
      * DESCRIPTION : PURGE DECEASED CUSTOMERS
      *=============================================================

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAM133P.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-REC PIC X(66).
       LINKAGE SECTION.
       01 LS-LIB PIC X(10).
       PROCEDURE DIVISION USING LS-LIB.
       0001-MAIN.
           PERFORM 1000-CHECK.
           PERFORM 2000-DELETE.
           GOBACK.
       1000-CHECK.
           CALL "SAM133V" USING WS-REC
           END-CALL.
       2000-DELETE.
           EXEC SQL
               DELETE FROM CUSMASP WHERE DECDT > 0
           END-EXEC.
           CALL "SAM133A" USING WS-REC LS-LIB
           END-CALL.
