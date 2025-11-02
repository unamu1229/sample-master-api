#!/bin/bash

# 開発サーバー起動スクリプト

# プロジェクトルートディレクトリに移動
cd "$(dirname "$0")"

# バックエンドタイプを引数から取得（デフォルトはgo）
BACKEND_TYPE=${1:-go}

echo "======================================"
echo "マスタ管理システム 起動"
echo "バックエンド: $BACKEND_TYPE"
echo "======================================"
echo ""

# バックエンドを起動 (バックグラウンド)
if [ "$BACKEND_TYPE" = "go" ]; then
    echo "🚀 バックエンド (Golang) を起動中..."
    cd backend-go
    # Airがインストールされているか確認
    if command -v air &> /dev/null; then
        air > ../backend.log 2>&1 &
    else
        go run main.go > ../backend.log 2>&1 &
    fi
    BACKEND_PID=$!
    echo "✓ バックエンドが起動しました (PID: $BACKEND_PID)"
    echo "  ログ: backend.log"
    echo "  URL: http://localhost:8080"
    echo ""
elif [ "$BACKEND_TYPE" = "nestjs" ]; then
    echo "🚀 バックエンド (NestJS) を起動中..."
    cd backend-nestjs
    npm run start:dev > ../backend.log 2>&1 &
    BACKEND_PID=$!
    echo "✓ バックエンドが起動しました (PID: $BACKEND_PID)"
    echo "  ログ: backend.log"
    echo "  URL: http://localhost:8080"
    echo ""
elif [ "$BACKEND_TYPE" = "laravel" ]; then
    echo "🚀 バックエンド (Laravel) を起動中..."
    cd backend-laravel
    php artisan serve --host=0.0.0.0 --port=8080 > ../backend.log 2>&1 &
    BACKEND_PID=$!
    echo "✓ バックエンドが起動しました (PID: $BACKEND_PID)"
    echo "  ログ: backend.log"
    echo "  URL: http://localhost:8080"
    echo ""
else
    echo "❌ 無効なバックエンドタイプ: $BACKEND_TYPE"
    echo "使用方法: ./start.sh [go|nestjs|laravel]"
    exit 1
fi

# フロントエンドを起動 (バックグラウンド)
echo "🚀 フロントエンドを起動中..."
cd ../frontend
npm run dev > ../frontend.log 2>&1 &
FRONTEND_PID=$!
echo "✓ フロントエンドが起動しました (PID: $FRONTEND_PID)"
echo "  ログ: frontend.log"
echo "  URL: http://localhost:3000"
echo ""

echo "======================================"
echo "✅ すべてのサービスが起動しました"
echo "======================================"
echo ""
echo "プロセスID:"
echo "  バックエンド: $BACKEND_PID"
echo "  フロントエンド: $FRONTEND_PID"
echo ""
echo "停止するには:"
echo "  kill $BACKEND_PID $FRONTEND_PID"
echo ""
echo "または Ctrl+C を押してください"
echo ""

# プロセスIDをファイルに保存
echo "$BACKEND_PID" > .backend.pid
echo "$FRONTEND_PID" > .frontend.pid

# Ctrl+Cで停止できるように待機
trap "echo ''; echo '停止中...'; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; rm -f .backend.pid .frontend.pid; echo '✓ 停止しました'; exit" INT TERM

# ログをtailで表示
echo "ログを表示中... (Ctrl+Cで停止)"
echo ""
tail -f backend.log frontend.log
