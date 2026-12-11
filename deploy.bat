@echo off
title MASSBD Portal - Auto Deploy to GitHub
color 0b

echo ========================================================
echo   🚀 MASSBD PORTAL AUTO-DEPLOY SYSTEM
echo ========================================================
echo.

cd /d "J:\USD INCOME AND WRITING"

echo [1/4] Checking Git repository...
if not exist ".git" (
    echo Initializing Git repository...
    git init
    git branch -M main
    git remote add origin https://github.com/MDHOSSAIN7770h/massbd-portal.git
)

echo [2/4] Staging updated files...
git add index.html admin.html bdt-content-writing.html deploy.bat

echo [3/4] Committing updates with timestamp...
for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set datetime=%%I
set timestamp=%datetime:~0,4%-%datetime:~4,2%-%datetime:~6,2% %datetime:~8,2%:%datetime:~10,2%
git commit -m "Auto-update MASSBD Portal [%timestamp%]"

echo [4/4] Pushing live to GitHub Pages...
git push origin main

echo.
echo ========================================================
echo   ✅ SUCCESS! Your website has been updated worldwide:
echo   🌐 https://mdhossain7770h.github.io/massbd-portal/
echo ========================================================
echo.
pause