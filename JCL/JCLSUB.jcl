//JCLSUB JOB (ACCOUNT),'SUBPROGRAMA',NOTIFY=&SYSUID, 
//    MSGCLASS=A,CLASS=A,MSGLEVEL=(1,1),REGION=0M,TIME=(0,7) 
//**************************************************************** 
//SETP SET PGM=DATEOK 
//**************************************************************** 
//* STEP 1 COMPILAR Y LINKEDITAR COBOL PARA SUBPROGRAMA 
//**************************************************************** 
//COMPILE      EXEC IGYWCL, 
//             PARM.COBOL='DYNAM,LIB,APOST,XREF,MAP,OFFSET' 
//COBOL.SYSIN  DD DSN=FELIX.CURSO.FUENTES(&PGM),DISP=SHR 
//SYSLIB       DD DSN=FELIX.CURSO.COPY,DISP=SHR 
//STEPLIB      DD DSN=IGY420.SIGYCOMP,DISP=SHR 
//COBOL.SYSPRINT DD SYSOUT=* 
//LKED.SYSLMOD DD DSN=FELIX.CURSO.LOAD(&PGM),DISP=SHR 
