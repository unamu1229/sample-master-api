#!/bin/bash

# マスタ管理システム セットアップスクリプト

echo "======================================"
echo "マスタ管理システム セットアップ"
echo "======================================"
echo ""

# プロジェクトルートディレクトリに移動
cd "$(dirname "$0")"

# バックエンドのセットアップ
echo "📦 バックエンドのセットアップを開始..."
cd backend

if ! command -v go &> /dev/null; then
    echo "❌ Goがインストールされていません。Go 1.21以上をインストールしてください。"
    exit 1
fi

echo "✓ Goが検出されました: $(go version)"

echo "依存パッケージをダウンロード中..."
go mod download

echo "Airをインストール中..."
go install github.com/cosmtrek/air@latest

echo "✅ バックエンドのセットアップが完了しました"
echo ""

# フロントエンドのセットアップ
echo "📦 フロントエンドのセットアップを開始..."
cd ../frontend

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
echo "【バックエンド】"
echo "  cd backend && air"
echo "  → http://localhost:8080 で起動"
echo ""
echo "【フロントエンド】"
echo "  cd frontend && npm run dev"
echo "  → http://localhost:3000 で起動"
echo ""
