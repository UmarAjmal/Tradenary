@echo off
cd /d "%~dp0"
set "GIT=git"
if exist "C:\Program Files\Git\cmd\git.exe" set "GIT=C:\Program Files\Git\cmd\git.exe"

echo GitHub push - SHA256 repo fix
echo.
echo Your commit e7d2149 is LOCAL only until push succeeds.
echo.

if exist .git (
  echo Removing old SHA-1 .git...
  rmdir /s /q .git
)

"%GIT%" init --object-format=sha256 -b main
"%GIT%" remote add origin https://github.com/UmarAjmal/Tradenary.git
"%GIT%" add -A
"%GIT%" reset HEAD core/.env 2>nul
"%GIT%" reset HEAD .env 2>nul
"%GIT%" commit -m "Initial Tradenary project upload for XAMPP"
"%GIT%" push -u origin main --force

if %ERRORLEVEL% EQU 0 (
  echo.
  echo Done: https://github.com/UmarAjmal/Tradenary/tree/main
) else (
  echo.
  echo Push failed - use GitHub Personal Access Token as password.
)

pause