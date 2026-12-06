@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "parts="
for /f "delims=" %%f in ('dir /b /on "AI虛擬白板_完整版.zip.*" 2^>nul') do (
    if defined parts (set "parts=!parts!+%%f") else (set "parts=%%f")
)

if not defined parts (
    echo.
    echo 找不到分卷檔。請確認 AI虛擬白板_完整版.zip.001 .002 .003 ... 都和這個檔在同一個資料夾。
    echo.
    pause
    exit /b 1
)

echo.
echo 正在合併分卷，請稍候（檔案很大，可能要幾分鐘）...
copy /b !parts! "AI虛擬白板_完整版.zip" >nul
if errorlevel 1 (
    echo 合併失敗，請確認分卷檔是否完整下載。
    pause
    exit /b 1
)

echo.
echo 完成！已產生 AI虛擬白板_完整版.zip
echo 請用解壓縮軟體解開，再雙擊裡面的 AI虛擬白板.exe 使用。
echo.
pause
