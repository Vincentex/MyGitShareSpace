@echo off

REM 切換到 bat 所在資料夾
cd /d %~dp0
echo 当前資料夾: %cd%

REM 確認是否要 commit & push
set /p confirm=你確定要 commit 並 push 嗎？(Y/N): 
if /I NOT "%confirm%"=="Y" (
    echo 已取消操作。
    pause
    exit /b
)

REM 取得當前日期時間作為 commit 訊息
for /f "tokens=1-4 delims=/: " %%a in ('echo %date% %time%') do (
    set datetime=%%a-%%b-%%c_%%d
)

REM 添加所有檔案
git add --all :!Output

REM Commit
git commit -m "Auto commit %datetime%"

REM Push
git push

echo 上傳完成!
pause
