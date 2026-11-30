@echo off
setlocal
cd /d "%~dp0"
call installer\build-installer.bat %*
