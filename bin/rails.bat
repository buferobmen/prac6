@echo off
setlocal
set "RUBYOPT="
set "BUNDLE_GEMFILE=%~dp0..\Gemfile"
"C:\Ruby40-x64\bin\ruby.exe" "%~dp0rails" %*
