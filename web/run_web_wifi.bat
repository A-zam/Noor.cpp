@echo off
rem Same as run_web.bat, but phones on the same wifi can open it (for the exhibition).
rem It prints the address to open on the phone. Windows may ask to allow Node.js through the
rem firewall: allow it on private networks.
rem Every 10 minutes the sample data is put back from the folder data-sample, which is created
rem from the current data folder the first time. Run "git restore data" first for a clean copy,
rem and delete data-sample if you ever change the sample data on purpose.
cd /d "%~dp0.."
if not exist data-sample xcopy /E /I /Y data data-sample >nul
set HOST=0.0.0.0
set DEMO_RESET_MINUTES=10
call web\run_web.bat
