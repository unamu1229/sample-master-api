#!/bin/bash

# マスタ管理システム セットアップスクリプト

echo "======================================"
echo "マスタ管理システム セットアップ"
echo "======================================"
echo ""

# プロジェクトルートディレクトリに移動
cd "$(dirname "$0")"

# バックエンド (Golang) のセットアップ
echo "📦 バックエンド (Golang) のセットアップを開始..."
cd backend-go

if ! command -v go &> /dev/null; then
    echo "❌ Goがインストールされていません。Go 1.21以上をインストールしてください。"
    exit 1
fi

echo "✓ Goが検出されました: $(go version)"

echo "依存パッケージをダウンロード中..."
go mod tidy

echo "✅ バックエンド (Golang) のセットアップが完了しました"
echo ""

# バックエンド (NestJS) のセットアップ
echo "📦 バックエンド (NestJS) のセットアップを開始..."
cd ../backend-nestjs

if ! command -v node &> /dev/null; then
    echo "❌ Node.jsがインストールされていません。Node.js 18以上をインストールしてください。"
    cd ..
else
    echo "✓ Node.jsが検出されました: $(node --version)"
    
    echo "依存パッケージをインストール中..."
    npm install
    
    echo "✅ バックエンド (NestJS) のセットアップが完了しました"
    cd ..
fi
echo ""

# フロントエンドのセットアップ
echo "📦 フロントエンドのセットアップを開始..."
cd frontend

if ! command -v node &> /dev/null; then
    echo "❌ Node.jsがインストールされていません。Node.js 18以上をインストールしてください。"
    exit 1
fi

echo "✓ Node.jsが検出されました: $(node --version)"

echo "依存パッケージをインストール中..."
npm install

echo "APIクライアントを生成中..."
npm run generate-api

echo "✅ フロントエンドのセットアップが完了しました"
echo ""

# 完了メッセージ
echo "======================================"
echo "✅ セットアップが完了しました！"
echo "======================================"
echo ""
echo "以下のコマンドでアプリケーションを起動してください:"
echo ""
echo "【バックエンド (Golang)】"
echo "  cd backend-go && go run main.go"
echo "  → http://localhost:8080 で起動"
echo ""
echo "【バックエンド (NestJS)】"
echo "  cd backend-nestjs && npm run start:dev"
echo "  → http://localhost:8080 で起動"
echo ""
echo "【フロントエンド】"
echo "  cd frontend && npm run dev"
echo "  → http://localhost:3000 で起動"
echo ""
echo "または、起動スクリプトを使用:"
echo "  ./start.sh go      # Golangバックエンド"
echo "  ./start.sh nestjs  # NestJSバックエンド"
echo ""
