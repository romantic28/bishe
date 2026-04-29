@echo off
REM AI客服功能测试脚本（Windows版本）
REM 使用方法: test-ai-chat.bat

setlocal enabledelayedexpansion

echo.
echo ==========================================
echo AI客服功能测试脚本
echo ==========================================
echo.

REM 配置
set API_URL=http://localhost:5000/api
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c%%a%%b)
for /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a%%b)
set SESSION_ID=test_session_%mydate%_%mytime%

echo 测试配置：
echo   API地址: %API_URL%
echo   会话ID: %SESSION_ID%
echo.

REM 测试1: 普通对话
echo 测试1: 普通对话接口
echo 请求: POST %API_URL%/ai/chat
echo 消息: 这门课需要什么基础？
echo.

curl -s -X POST "%API_URL%/ai/chat" ^
  -H "Content-Type: application/json" ^
  -d "{\"message\": \"这门课需要什么基础？\", \"sessionId\": \"%SESSION_ID%\"}"

echo.
echo.

REM 测试2: 多轮对话
echo 测试2: 多轮对话（使用同一sessionId）
echo 请求: POST %API_URL%/ai/chat
echo 消息: 能详细说一下吗？
echo.

curl -s -X POST "%API_URL%/ai/chat" ^
  -H "Content-Type: application/json" ^
  -d "{\"message\": \"能详细说一下吗？\", \"sessionId\": \"%SESSION_ID%\"}"

echo.
echo.

REM 测试3: 清除会话
echo 测试3: 清除会话
echo 请求: DELETE %API_URL%/ai/chat/session/%SESSION_ID%
echo.

curl -s -X DELETE "%API_URL%/ai/chat/session/%SESSION_ID%"

echo.
echo.
echo ==========================================
echo 测试完成！
echo ==========================================
echo.
echo 提示：
echo   - 如果测试失败，请检查：
echo     1. 项目是否正常启动（端口5000）
echo     2. API Key是否正确配置
echo     3. 网络连接是否正常
echo   - 查看日志: project\target\logs\app.log
echo.

pause
