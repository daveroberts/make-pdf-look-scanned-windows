@echo off
setlocal

REM Check for input argument
if "%~1"=="" (
    echo Usage: scanpdf input.pdf
    exit /b 1
)

REM Input file (with path)
set "INPUT=%~1"

REM Extract path + filename (no extension)
set "DIR=%~dp1"
set "NAME=%~n1"

REM Build output filename
set "OUTPUT=%DIR%%NAME%_scanned.pdf"

REM Run ImageMagick
magick -density 90 "%INPUT%" ^
    -rotate 0.5 ^
    -attenuate 0.2 +noise Multiplicative ^
    -colorspace Gray ^
    "%OUTPUT%"

echo Done:
echo %OUTPUT%