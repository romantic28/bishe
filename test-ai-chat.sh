#!/bin/bash

# AI客服功能测试脚本
# 使用方法: bash test-ai-chat.sh

echo "=========================================="
echo "AI客服功能测试脚本"
echo "=========================================="
echo ""

# 配置
API_URL="http://localhost:5000/api"
SESSION_ID="test_session_$(date +%s)"

echo "📝 测试配置："
echo "  API地址: $API_URL"
echo "  会话ID: $SESSION_ID"
echo ""

# 测试1: 普通对话
echo "🧪 测试1: 普通对话接口"
echo "请求: POST $API_URL/ai/chat"
echo "消息: 这门课需要什么基础？"
echo ""

RESPONSE=$(curl -s -X POST "$API_URL/ai/chat" \
  -H "Content-Type: application/json" \
  -d "{
    \"message\": \"这门课需要什么基础？\",
    \"sessionId\": \"$SESSION_ID\"
  }")

echo "响应:"
echo "$RESPONSE" | jq '.' 2>/dev/null || echo "$RESPONSE"
echo ""

# 提取回复
REPLY=$(echo "$RESPONSE" | jq -r '.result.reply' 2>/dev/null)
if [ "$REPLY" != "null" ] && [ ! -z "$REPLY" ]; then
    echo "✅ 测试1通过"
    echo "AI回复: $REPLY"
else
    echo "❌ 测试1失败"
fi
echo ""

# 测试2: 多轮对话
echo "🧪 测试2: 多轮对话（使用同一sessionId）"
echo "请求: POST $API_URL/ai/chat"
echo "消息: 能详细说一下吗？"
echo ""

RESPONSE2=$(curl -s -X POST "$API_URL/ai/chat" \
  -H "Content-Type: application/json" \
  -d "{
    \"message\": \"能详细说一下吗？\",
    \"sessionId\": \"$SESSION_ID\"
  }")

echo "响应:"
echo "$RESPONSE2" | jq '.' 2>/dev/null || echo "$RESPONSE2"
echo ""

REPLY2=$(echo "$RESPONSE2" | jq -r '.result.reply' 2>/dev/null)
if [ "$REPLY2" != "null" ] && [ ! -z "$REPLY2" ]; then
    echo "✅ 测试2通过"
    echo "AI回复: $REPLY2"
else
    echo "❌ 测试2失败"
fi
echo ""

# 测试3: 清除会话
echo "🧪 测试3: 清除会话"
echo "请求: DELETE $API_URL/ai/chat/session/$SESSION_ID"
echo ""

RESPONSE3=$(curl -s -X DELETE "$API_URL/ai/chat/session/$SESSION_ID")

echo "响应:"
echo "$RESPONSE3" | jq '.' 2>/dev/null || echo "$RESPONSE3"
echo ""

CLEAR_RESULT=$(echo "$RESPONSE3" | jq -r '.result' 2>/dev/null)
if [ "$CLEAR_RESULT" != "null" ] && [ ! -z "$CLEAR_RESULT" ]; then
    echo "✅ 测试3通过"
else
    echo "❌ 测试3失败"
fi
echo ""

echo "=========================================="
echo "测试完成！"
echo "=========================================="
echo ""
echo "📌 提示："
echo "  - 如果测试失败，请检查："
echo "    1. 项目是否正常启动（端口5000）"
echo "    2. API Key是否正确配置"
echo "    3. 网络连接是否正常"
echo "  - 查看日志: tail -f logs/app.log"
echo ""
