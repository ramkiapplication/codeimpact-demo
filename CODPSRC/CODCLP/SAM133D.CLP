/*--------------------------------------------------------------*/
/*  PROGRAM ID       : SAM133D                                    */
/*  SHORT DESCRIPTION: NIGHTLY CUSTOMER PURGE JOB                 */
/*--------------------------------------------------------------*/
BEGIN:   PGM        PARM(&LIB)
         DCL        VAR(&LIB) TYPE(*CHAR) LEN(10)
         OVRDBF     FILE(CUSIN) TOFILE(&LIB/CUSMASP)
         CALL       PGM(SAM133P) PARM(&LIB)
         CALL       PGM(SAM133K) PARM(&LIB)
ENDPGM:  ENDPGM
