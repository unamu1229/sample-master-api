# クイックスタートガイド 🚀

## 3ステップで始める

### ステップ 1: セットアップ

```bash
./setup.sh
```

このスクリプトが以下を実行します:
- Goの依存パッケージのダウンロード
- Airのインストール (ホットリロード用)
- Node.jsの依存パッケージのインストール
- OpenAPI GeneratorでTypeScriptクライアントを自動生成

### ステップ 2: 起動

**方法A: 簡単起動 (推奨)**
```bash
./start.sh
```

**方法B: 個別起動**

ターミナル1 (バックエンド):
```bash
cd backend
air
```

ターミナル2 (フロントエンド):
```bash
cd frontend
npm run dev
```

### ステップ 3: アクセス

- **管理画面**: http://localhost:3000
- **API**: http://localhost:8080
- **API Health Check**: http://localhost:8080/health

## 停止方法

```bash
./stop.sh
```

または `Ctrl+C` で停止します。

## 主な機能

### ✅ マスタデータのCRUD操作
- ✨ 新規作成
- 📝 編集
- 🗑️ 削除
- 📋 一覧表示

### 🔧 技術的な特徴
- **OpenAPI Generator**: API仕様からTypeScriptクライアントを自動生成
- **型安全**: TypeScriptによる型チェック
- **ホットリロード**: バックエンド・フロントエンド共に自動リロード対応
- **モダンUI**: Tailwind CSSによる美しいデザイン

## トラブルシューティング

### ポートが使用中の場合

バックエンド (8080) またはフロントエンド (3000) のポートが使用中の場合:

```bash
# 使用中のポートを確認
lsof -i :8080
lsof -i :3000

# プロセスを停止
kill -9 <PID>
```

### APIクライアントが見つからない

```bash
cd frontend
npm run generate-api
```

### データベースをリセット

```bash
rm backend/master.db
# サーバーを再起動
```

## 次のステップ

- `openapi.yaml` を編集してAPIを拡張
- `frontend/src/app/page.tsx` を編集してUIをカスタマイズ
- `backend/models/` に新しいモデルを追加

詳細は [README.md](./README.md) を参照してください。
