@echo off
set "F=%~dp0index.html"
set "F=%F:\=/%"
start "" msedge --app="file:///%F%" --start-fullscreen || start "" "%~dp0index.html"
