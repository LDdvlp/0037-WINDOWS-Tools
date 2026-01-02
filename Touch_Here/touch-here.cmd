@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM %~1 = dossier cible (fourni par %V)
set "DIR=%~1"
if not defined DIR set "DIR=%CD%"

REM Nom par defaut (equivalent touch)
set "BASE=NewFile"
set "EXT=.txt"

REM Verification du dossier
if not exist "%DIR%\." (
  echo [touch-here] Dossier introuvable : "%DIR%"
  exit /b 2
)

REM Gestion des collisions : NewFile.txt, NewFile (2).txt, etc.
set "FILE=%DIR%\%BASE%%EXT%"
if not exist "%FILE%" goto create

set /a n=2
:loop
set "FILE=%DIR%\%BASE% (!n!)%EXT%"
if not exist "%FILE%" goto create
set /a n+=1
goto loop

:create
type nul > "%FILE%"

REM Ouvre l'explorateur avec le fichier selectionne (F2 direct)
explorer /select,"%FILE%"

endlocal
exit /b 0
