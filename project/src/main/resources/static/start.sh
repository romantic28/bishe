#!/bin/bash

# 学智云前端项目启动脚本

echo ""
echo "========================================"
echo "  学智云 · 学生自主学习平台"
echo "  前端项目启动脚本"
echo "========================================"
echo ""

# 检查 Node.js
if ! command -v node &> /dev/null; then
    echo "[错误] 未检测到 Node.js，请先安装 Node.js"
    echo "下载地址: https://nodejs.org/"
    exit 1
fi

echo "[✓] Node.js 已安装"
node --version
npm --version
echo ""

# 检查依赖
if [ ! -d "node_modules" ]; then
    echo "[信息] 首次运行，正在安装依赖..."
    echo "这可能需要几分钟，请耐心等待..."
    echo ""
    npm install
    if [ $? -ne 0 ]; then
        echo "[错误] 依赖安装失败"
        exit 1
    fi
    echo "[✓] 依赖安装完成"
    echo ""
fi

# 启动开发服务器
echo "[信息] 正在启动开发服务器..."
echo ""
echo "访问地址: http://localhost:3000"
echo "按 Ctrl+C 停止服务器"
echo ""

npm run dev
