@echo off
chcp 65001 >nul
title rea 本地启动台
cd /d "%~dp0"

:menu
cls
echo ==================================================
echo   REA - Reverse Engineer Anything  本地启动台
echo ==================================================
echo   源码目录: %~dp0
echo.
echo   [1] 检查环境（Node / npm 版本与要求）
echo   [2] 打开源码目录
echo   [3] 注册到我的 agent（npx rea-agents setup）
echo   [4] 全局安装命令行 rea
echo   [5] 更新 REA
echo   [6] 打开本地文档目录 docs
echo   [7] 查看当前版本信息
echo   [8] 从上游拉取更新
echo   [0] 退出
echo.
set /p choice=请输入序号并回车: 

if "%choice%"=="1" ( call :env & goto menu )
if "%choice%"=="2" ( start "" "%~dp0" & goto menu )
if "%choice%"=="3" ( call :setup & goto menu )
if "%choice%"=="4" ( call :global & goto menu )
if "%choice%"=="5" ( call :update & goto menu )
if "%choice%"=="6" ( start "" "%~dp0docs" & goto menu )
if "%choice%"=="7" ( call :info & goto menu )
if "%choice%"=="8" ( call :pull & goto menu )
if "%choice%"=="0" exit /b
goto menu

:env
cls
echo === Node 版本 ===
node --version 2>&1
echo === npm 版本 ===
npm --version 2>&1
echo.
echo 要求: Node.js 22.x ^(^>=22.19^) / 24.x ^(^>=24.11^) / 26+，外加 npm
echo 原生反编译另需 Hopper、Ghidra 或 IDA（自行安装并授权）
echo.
echo === rea 命令 ===
where rea 2>nul || echo 未全局安装 rea（可用菜单 4 安装）
pause
goto :eof

:setup
cls
echo 将运行: npx rea-agents setup
echo 它会备份现有配置，为选中的 agent 写入 MCP 连接与调查技能；装完请重启 agent。
echo 提示：请在受信任目录、且不在被分析项目的目录内运行。
echo.
pause
npx rea-agents setup
echo.
echo 完成。请重启你的 agent 后再试。
pause
goto :eof

:global
cls
npm install --global rea-agents
echo.
rea --help
pause
goto :eof

:update
cls
echo 已全局安装的话执行 rea update；用 npx 的话刷新 setup。
where rea >nul 2>nul && ( rea update ) || ( npx rea-agents@latest setup )
echo.
echo 完成。若更新了 agent 注册，请重启 agent。
pause
goto :eof

:info
cls
git log -1 --format="最新提交: %%h  %%ad  %%s" --date=iso
git branch --show-current
git remote -v
echo.
echo 与上游差异（左 origin/右 upstream）:
git rev-list --left-right --count origin/main...upstream/main
pause
goto :eof

:pull
cls
echo 正在从上游拉取更新...
git fetch upstream
git merge upstream/main
echo.
echo 完成。离线备份目录不做同步，保持冻结快照。
pause
goto :eof
