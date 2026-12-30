@ECHO OFF
CLS

Title Creating VideoBackgroundAutoSwitcher Installer

IF "%programfiles(x86)%XXX"=="XXX" GOTO 32BIT
    SET PROGS=%ProgramFiles%
    GOTO CONT
:32BIT
    SET PROGS=%ProgramFiles(x86)%
:CONT

IF NOT EXIST "%PROGS%\Team MediaPortal\MediaPortal\" SET PROGS=C:\

FOR /F "tokens=*" %%i IN ('..\Tools\Tools\sigcheck.exe /accepteula /nobanner /n "..\VideoBackgroundAutoSwitcher\bin\Release\VideoBackgroundAutoSwitcher.dll"') DO (SET version=%%i)

COPY ..\MPEI\VideoBackgroundAutoSwitcher.xmp2 ..\MPEI\VideoBackgroundAutoSwitcherTemp.xmp2
CD ..\MPEI
"%PROGS%\Team MediaPortal\MediaPortal\MPEMaker.exe" VideoBackgroundAutoSwitcherTemp.xmp2 /B /V=%version% /UpdateXML
CD ..\build
DEL ..\MPEI\VideoBackgroundAutoSwitcherTemp.xmp2
