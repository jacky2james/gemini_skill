@echo off
setlocal enabledelayedexpansion

set "REPO_URL=https://github.com/jacky2james/gemini_skill.git"
set "REPO_DIR=%USERPROFILE%\gemini_skill"
set "SKILLS_DEST=%USERPROFILE%\.gemini\config\skills"

echo === Syncing Antigravity Global Skills (Windows) ===

if exist "%REPO_DIR%\.git" (
    echo Updating existing repo at "%REPO_DIR%"...
    git -C "%REPO_DIR%" pull --ff-only
    if errorlevel 1 (
        echo [Error] git pull failed.
        pause
        exit /b 1
    )
) else (
    echo Cloning "%REPO_URL%" to "%REPO_DIR%"...
    git clone "%REPO_URL%" "%REPO_DIR%"
    if errorlevel 1 (
        echo [Error] git clone failed.
        pause
        exit /b 1
    )
)

if not exist "%SKILLS_DEST%" mkdir "%SKILLS_DEST%"

for /d %%D in ("%REPO_DIR%\skills\*") do (
    echo Syncing skill: %%~nxD
    xcopy "%%D" "%SKILLS_DEST%\%%~nxD\" /E /I /Y >nul
)

echo.
echo Done! All skills synced to:
echo   %SKILLS_DEST%
pause
