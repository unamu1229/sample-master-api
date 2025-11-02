#!/bin/bash

# 開発サーバー停止スクリプト

cd "$(dirname "$0")"

echo "停止中..."

if [ -f .backend.pid ]; then
    BACKEND_PID=$(cat .backend.pid)
    kill $BACKEND_PID 2>/dev/null
    rm .backend.pid
    echo "✓ バックエンドを停止しました"
fi

if [ -f .frontend.pid ]; then
    FRONTEND_PID=$(cat .frontend.pid)
    kill $FRONTEND_PID 2>/dev/null
    rm .frontend.pid
    echo "✓ フロントエンドを停止しました"
fi

echo "✅ すべてのサービスを停止しました"
