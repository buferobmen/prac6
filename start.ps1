$ErrorActionPreference = "Stop"
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

Set-Location $projectRoot
Remove-Item Env:RUBYOPT -ErrorAction SilentlyContinue
$env:BUNDLE_GEMFILE = Join-Path $projectRoot "Gemfile"

& "C:\Ruby40-x64\bin\ruby.exe" ".\bin\rails" "server"
