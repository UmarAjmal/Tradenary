@echo off
cd /d "%~dp0"
set "GIT=git"
if exist "C:\Program Files\Git\cmd\git.exe" set "GIT=C:\Program Files\Git\cmd\git.exe"

echo Fixing GitHub push - secrets removed from repo files
echo.

"%GIT%" add -A
"%GIT%" reset HEAD core/.env 2>nul
"%GIT%" reset HEAD .env 2>nul
"%GIT%" rm --cached -f assets/admin/push_config.json 2>nul

"%GIT%" status

"%GIT%" commit --amend -m "Initial Tradenary upload (secrets redacted for GitHub)"

echo.
echo Force push to GitHub...
"%GIT%" push -u origin main --force

if %ERRORLEVEL% EQU 0 (
  echo SUCCESS: https://github.com/UmarAjmal/Tradenary
) else (
  echo If blocked again, run: git grep sk_test  and fix any remaining keys.
)

pause