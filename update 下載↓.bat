@echo off
echo 這個操作會強制重置到 origin/main，所有本地修改都會丟失！
set /p confirm=你確定要繼續嗎？(Y/N): 

if /I "%confirm%"=="Y" (
    echo 開始執行...
    git fetch origin
    git reset --hard origin/main
    echo 已完成重置！
) else (
    echo 已取消操作。
)

pause