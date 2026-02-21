@echo off
setlocal
title Simple Game

:: --- 1. STARTUP CHOICE POPUP ---
echo res = MsgBox("Ransomware Run?", 4+32, "Simple Horror Game") > choice.vbs
echo WScript.Quit res >> choice.vbs

:: Run the popup and check the answer (6 = Yes, 7 = No)
wscript.exe choice.vbs
set /a answer=%errorlevel%
del choice.vbs

if %answer% neq 6 (
    exit
)

:: --- 2. INITIALIZE CHAOS ---
color 0c
title !!! HORROR RANSOMWARE: SYSTEM COMPROMISED !!!
echo [!] INITIALIZING ENCRYPTION PROTOCOL...
timeout /t 2 >nul

:: Create Ghost-Typer Script
echo Set shell = CreateObject("Wscript.Shell") > ghost.vbs
echo shell.Run "notepad.exe" >> ghost.vbs
echo WScript.Sleep 1500 >> ghost.vbs
echo shell.SendKeys "What Happened? " >> ghost.vbs
echo WScript.Sleep 500 >> ghost.vbs
echo shell.SendKeys "Your files have been encrypted by the Horror Ransomware. " >> ghost.vbs
echo WScript.Sleep 500 >> ghost.vbs
echo shell.SendKeys "You have 5 minutes until your system shuts off." >> ghost.vbs

:: Create Popup and Countdown (300 seconds = 5 Minutes)
echo Set shell = CreateObject("Wscript.Shell") > countdown.vbs
echo shell.Run "shutdown -s -t 300 -c ""HORROR RANSOMWARE: 5 Minutes Remaining.""" >> countdown.vbs
echo MsgBox "ENCRYPTION COMPLETE. 5 MINUTE TIMER STARTED.", 0+16, "Horror Ransomware" >> countdown.vbs

:: --- 3. EXECUTE THE CHAOS ---
start wscript.exe ghost.vbs
start wscript.exe countdown.vbs

:: Spam 50 Folders on Desktop
for /L %%i in (1,1,50) do md "%userprofile%\desktop\HACKED_%%i"

:: Spam File Explorer (5 windows)
start explorer.exe
start explorer.exe
start explorer.exe
start explorer.exe
start explorer.exe

:: Spam 10 YouTube Tabs
set "url=https://www.youtube.com"
for /L %%i in (1,1,10) do (
    start "" "%url%"
)

:: Hacked Pop-up Spam
echo x=msgbox("CRITICAL ERROR: SYSTEM HACKED!", 0+16, "WINDOWS DEFENDER") > error.vbs
start wscript.exe error.vbs
start wscript.exe error.vbs

:: Fake Fullscreen Update
start https://fakeupdate.net

echo.
echo =======================================
echo    HORROR RANSOMWARE DEPLOYED.
echo =======================================
pause
