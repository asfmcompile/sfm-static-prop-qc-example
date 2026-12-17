@echo off
rem Compile crate.qc with SFM's own studiomdl.
rem Edit SFM below if Steam is installed somewhere else.
title studiomdl - crate.qc
set "SFM=C:\Program Files (x86)\Steam\steamapps\common\SourceFilmmaker\game"
cd /d "%~dp0"
"%SFM%\bin\studiomdl.exe" -game "%SFM%\usermod" -nop4 -nox360 crate.qc
pause
