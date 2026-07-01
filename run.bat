@echo off
echo === LINKING ===
tools\LINK.exe bin\data.obj bin\main.obj bin\graphics.obj bin\screens.obj bin\utils.obj , bin\game.exe;
IF ERRORLEVEL 1 GOTO fail
echo === RUNNING ===
bin\game.exe
GOTO end
:fail
echo LINK FAILED - fix errors above.
:end
pause
