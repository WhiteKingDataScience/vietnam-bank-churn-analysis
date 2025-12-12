@echo off
chcp 65001 > nul
setlocal enabledelayedexpansion

echo ========================================================
echo   AUTOMATED GITHUB PUSH SCRIPT (v5 - Aggressive Fix)
echo ========================================================

set "GIT_CMD=git"

:: ---------------------------------------------------------
:: 1. FIND GIT EXECUTABLE
:: ---------------------------------------------------------
where git >nul 2>nul
if %errorlevel% equ 0 goto :CHECK_IDENTITY

if exist "C:\Program Files\Git\cmd\git.exe" set "GIT_CMD=C:\Program Files\Git\cmd\git.exe" & goto :CHECK_IDENTITY
if exist "C:\Users\%USERNAME%\AppData\Local\Programs\Git\cmd\git.exe" set "GIT_CMD=C:\Users\%USERNAME%\AppData\Local\Programs\Git\cmd\git.exe" & goto :CHECK_IDENTITY

echo [ERROR] Git not found automatically.
set /p "GIT_CUSTOM_PATH=Enter full path to git.exe (or 'exit'): "
if /i "%GIT_CUSTOM_PATH%"=="exit" exit /b
if exist "%GIT_CUSTOM_PATH%" (
    set "GIT_CMD=%GIT_CUSTOM_PATH%"
) else (
    echo [ERROR] Invalid path. Exiting.
    pause
    exit /b
)

:CHECK_IDENTITY
echo.
echo [INFO] Using Git: "!GIT_CMD!"

:: ---------------------------------------------------------
:: 2. NETWORK FIXES (Aggressive)
:: ---------------------------------------------------------
echo.
echo [1/5] Applying Aggressive Network Fixes...
:: 1. Increase Buffer Size (500MB)
"%GIT_CMD%" config --global http.postBuffer 524288000
:: 2. Force HTTP/1.1
"%GIT_CMD%" config --global http.version HTTP/1.1
:: 3. Disable SSL Verification (Temporary for this push)
"%GIT_CMD%" config --global http.sslVerify false
:: 4. Unset Proxies again
"%GIT_CMD%" config --global --unset http.proxy >nul 2>&1
"%GIT_CMD%" config --global --unset https.proxy >nul 2>&1

echo [OK] Applied network config (Buffer, HTTP/1.1, NoSSL).

:: ---------------------------------------------------------
:: 3. CONFIGURE IDENTITY
:: ---------------------------------------------------------
echo.
echo [2/5] Checking Git Identity...
"%GIT_CMD%" config user.email >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] Git Identity not set. Commits will fail without this.
    echo Please enter your details:
    set /p "GIT_NAME=Enter your Name: "
    set /p "GIT_EMAIL=Enter your Email: "
    
    "%GIT_CMD%" config --global user.name "!GIT_NAME!"
    "%GIT_CMD%" config --global user.email "!GIT_EMAIL!"
) else (
    echo [OK] Identity already set.
)

:: ---------------------------------------------------------
:: 4. INITIALIZE & COMMIT
:: ---------------------------------------------------------
echo.
echo [3/5] Committing Files...
if not exist .git (
    "%GIT_CMD%" init
)

"%GIT_CMD%" add .
"%GIT_CMD%" commit -m "Initial commit: Vietnam Bank Churn Analysis Project" >nul 2>&1

:: Check commit success
"%GIT_CMD%" rev-parse HEAD >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] No changes to commit or commit failed.
    echo Proceeding to push anyway in case files are already committed...
)

:: ---------------------------------------------------------
:: 5. REMOTE SETUP & PUSH
:: ---------------------------------------------------------
echo.
echo [4/5] Setting up Remote...
set /p "REPO_URL=Enter your GitHub Repository URL: "

"%GIT_CMD%" branch -M main
"%GIT_CMD%" remote remove origin > nul 2>&1
"%GIT_CMD%" remote add origin %REPO_URL%

echo.
echo [5/5] Pushing to GitHub (This might take a while)...
"%GIT_CMD%" push -u origin main

if %errorlevel% equ 0 goto :SUCCESS
goto :FAILURE

:SUCCESS
echo.
echo ========================================================
echo   SUCCESS! Project pushed to GitHub successfully.
echo   [NOTE] Don't forget to re-enable SSL verify globally if needed.
echo ========================================================
"%GIT_CMD%" config --global http.sslVerify true
goto :END

:FAILURE
echo.
echo ========================================================
echo [ERROR] Failed to push even with aggressive fixes.
echo.
echo CRITICAL FALLBACK SOLUTION:
echo 1. Go to Github.com > Your Repository
echo 2. Click "Add file" > "Upload files"
echo 3. Drag and drop all project files into the browser.
echo 4. Click "Commit changes".
echo ========================================================
"%GIT_CMD%" config --global http.sslVerify true

:END
pause
