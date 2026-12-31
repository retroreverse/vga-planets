@ECHO OFF
REM ========================================================================
REM  VGA Planets (DOS) - Plain DOS Build Script
REM  Requires: Microsoft BASIC PDS 7.1 (BC.EXE, LINK.EXE 5.10, BCL71EFR.LIB,
REM            QBX.LIB) and PKLITE 1.15 (for HOST, HCONFIG, REF) on PATH.
REM ========================================================================
IF NOT EXIST OUT MD OUT

ECHO Building single-module DOS tools (BC 7.1 /O/Ot/T/C:512/Fs/G2)...
FOR %%P IN (INSTALL SENDMESS UNPACK RCONFIG MAKETURN HCONFIG REF VCR NAMERACE) DO (
  ECHO   Compiling %%P.BAS...
  CD SRC\%%P
  BC /O/Ot/T/C:512/Fs/G2 %%P.BAS;
  IF ERRORLEVEL 1 GOTO FAIL
  LINK /EX %%P.OBJ, ..\..\OUT\%%P.EXE, NUL, BCL71EFR.LIB;
  IF ERRORLEVEL 1 GOTO FAIL
  CD ..\..
)

ECHO Note: Multi-module programs (HOST 3.22/3.20, PLANETS, MASTER, CPLAYER)
ECHO require their per-target stub OBJs and link lists; see build.py.
GOTO END
:FAIL
ECHO *** BUILD FAILED ***
:END
