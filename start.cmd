@echo off
setlocal
cd /d "%~dp0"
set "RUBYOPT="
set "BUNDLE_GEMFILE=%~dp0Gemfile"
"C:\Ruby40-x64\bin\ruby.exe" ".\bin\rails" server
