      *=============================================================
      * PROGRAM ID  : SAM133I
      * DESCRIPTION : CUSTOMER INQUIRY BY CIF NUMBER
      *=============================================================

       IDENTIFICATION DIVISION.
       PROGRAM-ID. SAM133I.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT CUSFILE ASSIGN TO DATABASE-CUSMASL1
               ORGANIZATION IS INDEXED.
       DATA DIVISION.
       FILE SECTION.
       FD CUSFILE.
           COPY DDS-ALL-FORMATS OF CUSMASL1.
       WORKING-STORAGE SECTION.
       01 WS-CIFNO PIC X(12).
           COPY CUSLAB.
       LINKAGE SECTION.
       01 LS-CIFNO PIC X(12).
       PROCEDURE DIVISION USING LS-CIFNO.
       0001-MAIN.
           MOVE LS-CIFNO TO WS-CIFNO.
           GOBACK.
