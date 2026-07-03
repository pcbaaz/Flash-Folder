::[Bat To Exe Converter]
::
::YAwzoRdxOk+EWAjk
::fBw5plQjdCyDJGyX8VAjFBlRRAqDAE+/Fb4I5/jHxumIrF4VW+E0NbzOyrGcbcgW+ErhZtse331XmYYqABpLdlyibQBU
::YAwzuBVtJxjWCl3EqQJgSA==
::ZR4luwNxJguZRRnk
::Yhs/ulQjdF+5
::cxAkpRVqdFKZSDk=
::cBs/ulQjdF+5
::ZR41oxFsdFKZSDk=
::eBoioBt6dFKZSDk=
::cRo6pxp7LAbNWATEpCI=
::egkzugNsPRvcWATEpCI=
::dAsiuh18IRvcCxnZtBJQ
::cRYluBh/LU+EWAnk
::YxY4rhs+aU+JeA==
::cxY6rQJ7JhzQF1fEqQJQ
::ZQ05rAF9IBncCkqN+0xwdVs0
::ZQ05rAF9IAHYFVzEqQJQ
::eg0/rx1wNQPfEVWB+kM9LVsJDGQ=
::fBEirQZwNQPfEVWB+kM9LVsJDGQ=
::cRolqwZ3JBvQF1fEqQJQ
::dhA7uBVwLU+EWDk=
::YQ03rBFzNR3SWATElA==
::dhAmsQZ3MwfNWATElA==
::ZQ0/vhVqMQ3MEVWAtB9wSA==
::Zg8zqx1/OA3MEVWAtB9wSA==
::dhA7pRFwIByZRRnk
::Zh4grVQjdCyDJGyX8VAjFBlRRAqDAE+/Fb4I5/jHyeaGsUVdcu0zfIrJlLGWJYA=
::YB416Ek+ZW8=
::
::
::978f952a14a936cc963da21a135fa983
@echo off
title Flash Folder - Pc Baaz

:: Check if running as administrator
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

:: Set text color to Red and make window larger
color 0C
mode con cols=100 lines=35

setlocal enabledelayedexpansion

:start
cls
echo ============================================
echo           FLASH FOLDER
echo        Pc Baaz - YouTube Channel
echo     https://www.youtube.com/pcbaaz
echo ============================================
echo.
echo   1. Copy
echo   2. Move
echo   3. Delete
echo   4. Exit
echo.
echo ============================================
set /p c="Choose (1-4): "

if "%c%"=="1" goto copy
if "%c%"=="2" goto move
if "%c%"=="3" goto delete
if "%c%"=="4" exit
goto start

:select_folders
set "folders="
set "count=0"
:add_folder
echo.
echo Select a folder (or Cancel to finish)...
for /f "delims=" %%i in ('powershell -Command "Add-Type -AssemblyName System.Windows.Forms; $f=New-Object System.Windows.Forms.FolderBrowserDialog; $f.Description='Select Folder #%count%'; $f.ShowDialog()|out-null; $f.SelectedPath"') do set "folder=%%i"
if "%folder%"=="" goto :eof
if defined folders (
    set "folders=!folders!|%folder%"
) else (
    set "folders=%folder%"
)
set /a count+=1
echo Added: %folder%
echo.
set /p more="Add another? (y/n): "
if /i "!more!"=="y" goto add_folder
goto :eof

:copy
cls
echo ============================================
echo       FLASH FOLDER - COPY
echo ============================================
echo.
echo Select folders to COPY...
call :select_folders
if "%folders%"=="" goto start

echo.
echo Select DESTINATION folder...
for /f "delims=" %%i in ('powershell -Command "Add-Type -AssemblyName System.Windows.Forms; $f=New-Object System.Windows.Forms.FolderBrowserDialog; $f.Description='Select Destination Folder'; $f.ShowDialog()|out-null; $f.SelectedPath"') do set "dst=%%i"
if "%dst%"=="" goto start

echo.
echo Copying %count% folders...
set "startTime=%time%"

for %%a in ("%folders:|=" "%") do (
    for %%b in ("%%~a") do set "name=%%~nxb"
    set "dest=!dst!\!name!"
    robocopy "%%~a" "!dest!" /E /Z /MT:16 /R:2 /W:2 /NP /NFL /NDL >nul
)

set "endTime=%time%"
call :GetDuration %startTime% %endTime%

cls
echo ============================================
echo       FLASH FOLDER - COPY COMPLETE
echo ============================================
echo.
echo Folders copied: %count%
echo Total Time    : %duration%
echo.
echo ============================================
echo       Pc Baaz - https://www.youtube.com/pcbaaz
echo ============================================
pause
goto start

:move
cls
echo ============================================
echo       FLASH FOLDER - MOVE
echo ============================================
echo.
echo Select folders to MOVE...
call :select_folders
if "%folders%"=="" goto start

echo.
echo Select DESTINATION folder...
for /f "delims=" %%i in ('powershell -Command "Add-Type -AssemblyName System.Windows.Forms; $f=New-Object System.Windows.Forms.FolderBrowserDialog; $f.Description='Select Destination Folder'; $f.ShowDialog()|out-null; $f.SelectedPath"') do set "dst=%%i"
if "%dst%"=="" goto start

echo.
echo Moving %count% folders...
set "startTime=%time%"

for %%a in ("%folders:|=" "%") do (
    for %%b in ("%%~a") do set "name=%%~nxb"
    set "dest=!dst!\!name!"
    robocopy "%%~a" "!dest!" /E /Z /MT:16 /MOVE /R:2 /W:2 /NP /NFL /NDL >nul
)

set "endTime=%time%"
call :GetDuration %startTime% %endTime%

cls
echo ============================================
echo       FLASH FOLDER - MOVE COMPLETE
echo ============================================
echo.
echo Folders moved: %count%
echo Total Time    : %duration%
echo.
echo ============================================
echo       Pc Baaz - https://www.youtube.com/pcbaaz
echo ============================================
pause
goto start

:delete
cls
echo ============================================
echo       FLASH FOLDER - DELETE
echo ============================================
echo.
echo Select folders to DELETE...
call :select_folders
if "%folders%"=="" goto start

cls
echo ============================================
echo       FLASH FOLDER - DELETE CONFIRMATION
echo ============================================
echo.
echo Folders to delete:
echo --------------------------------
for %%a in ("%folders:|=" "%") do echo   - %%~a
echo --------------------------------
echo.
set /p confirm="Are you sure? (y/n): "
if /i not "%confirm%"=="y" goto start

echo.
echo Deleting %count% folders...
set "startTime=%time%"

for %%a in ("%folders:|=" "%") do (
    rmdir /S /Q "%%~a" 2>nul
)

set "endTime=%time%"
call :GetDuration %startTime% %endTime%

cls
echo ============================================
echo       FLASH FOLDER - DELETE COMPLETE
echo ============================================
echo.
echo Folders deleted: %count%
echo Total Time      : %duration%
echo.
echo ============================================
echo       Pc Baaz - https://www.youtube.com/pcbaaz
echo ============================================
pause
goto start

:GetDuration
set "start=%~1"
set "end=%~2"

for /f "tokens=1-4 delims=:., " %%a in ("%start%") do (
    set /a "h1=100%%a %% 100"
    set /a "m1=100%%b %% 100"
    set /a "s1=100%%c %% 100"
    set /a "ms1=100%%d %% 100"
)
for /f "tokens=1-4 delims=:., " %%a in ("%end%") do (
    set /a "h2=100%%a %% 100"
    set /a "m2=100%%b %% 100"
    set /a "s2=100%%c %% 100"
    set /a "ms2=100%%d %% 100"
)

set /a "total1=(h1*3600 + m1*60 + s1)*100 + ms1"
set /a "total2=(h2*3600 + m2*60 + s2)*100 + ms2"
set /a "diff=total2-total1"

if %diff% lss 0 set /a diff+=24*3600*100

set /a "sec=diff/100"
set /a "cent=diff%%100"

if %sec% lss 60 (
    set "duration=%sec%.%cent% seconds"
) else if %sec% lss 3600 (
    set /a "min=sec/60, sec=sec%%60"
    set "duration=%min% min %sec% sec"
) else (
    set /a "hour=sec/3600, sec=sec%%3600, min=sec/60, sec=sec%%60"
    set "duration=%hour% h %min% min %sec% sec"
)
exit /b