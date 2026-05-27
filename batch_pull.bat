@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
title Git 10个文件一批批量提交

echo ==============================================
echo          Git 批量提交（10个/批）
echo ==============================================
echo.

:: ===================== 配置区 =====================
:: 每次提交的文件数量（可改 5/20 等）
set "BATCH_SIZE=5"
:: 提交信息前缀
set "COMMIT_MSG=批量提交：自动提交一批文件"

:: ========== 在这里填写你的账号和令牌 ==========
set "GIT_USER=jiangtongxue___ya"
set "GIT_TOKEN=69f0977b9441c2276ab647f91226ef38"
:: ==============================================

:: ==================== 配置结束 ====================

:: 检查是否是git仓库
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo 错误：当前目录不是 Git 仓库！
    pause
    exit /b 1
)

echo 正在获取未提交的文件列表...
echo.

:: 循环处理，直到没有未提交文件
:LOOP
:: 统计未提交文件数量
for /f %%i in ('git status --porcelain 2^>nul ^| find /c /v ""') do set "FILE_COUNT=%%i"

if %FILE_COUNT% equ 0 (
    echo.
    echo ✅ 所有文件已全部提交完成！
    goto END
)

echo 📌 剩余未提交文件：%FILE_COUNT% 个
echo 🚀 正在提交一批（最多 %BATCH_SIZE% 个）...
echo.

:: 取前10个未提交文件，逐个add
set "ADDED=0"
for /f "delims=" %%f in ('git status --porcelain 2^>nul') do (
    if !ADDED! lss %BATCH_SIZE% (
        :: 提取文件路径（去掉状态码）
        set "file=%%f"
        set "file=!file:~3!"
        echo 添加：!file!
        git add "!file!" >nul 2>&1
        set /a ADDED+=1
    )
)

:: 提交
git commit -m "%COMMIT_MSG% (%DATE% %TIME%)"
echo.

:: 🔥 自动带令牌推送，无需输入账号密码
git push https://jiangtongxue___ya:69f0977b9441c2276ab647f91226ef38@gitee.com/jiangtongxue___ya/dairu4.git
echo.

echo ==============================================
echo 一批提交推送完成，继续下一批...
echo ==============================================
echo.
goto LOOP

:END
echo.
echo 🎉 全部任务完成！
pause
exit /b 0