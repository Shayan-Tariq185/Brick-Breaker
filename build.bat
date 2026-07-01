@echo off
echo === ASSEMBLING ===
tools\ML.exe /c /Fo bin\ files\data.asm
IF ERRORLEVEL 1 GOTO fail
tools\ML.exe /c /Fo bin\ files\main.asm
IF ERRORLEVEL 1 GOTO fail
tools\ML.exe /c /Fo bin\ files\graphics.asm
IF ERRORLEVEL 1 GOTO fail
tools\ML.exe /c /Fo bin\ files\screens.asm
IF ERRORLEVEL 1 GOTO fail
tools\ML.exe /c /Fo bin\ files\utils.asm
IF ERRORLEVEL 1 GOTO fail
echo === ASSEMBLY DONE ===
echo Now open DOSBox and run run.bat
GOTO end
:fail
echo ASSEMBLY FAILED - fix errors above.
:end
pause
