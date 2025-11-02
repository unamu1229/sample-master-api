# マスタ管理システム

Golang製のマスタ管理APIと、Next.js製の管理画面を含むフルスタックアプリケーションです。
APIとフロントエンドの連携には、OpenAPI Generatorで自動生成されたTypeScriptクライアントを使用しています。

## プロジェクト構成

```
master-api-golang/
├── backend/              # Golang API サーバー
│   ├── main.go          # エントリーポイント
│   ├── models/          # データモデル
│   ├── handlers/        # リクエストハンドラー
│   └── routes/          # ルーティング設定
├── frontend/            # Next.js 管理画面
│   ├── src/
│   │   ├── app/        # App Router
│   │   ├── components/ # Reactコンポーネント
│   │   └── lib/        # ライブラリ (自動生成されたAPIクライアントを含む)
│   └── package.json
├── openapi.yaml         # API仕様書 (OpenAPI 3.0)
└── README.md
```

## 技術スタック

### バックエンド
- **Go 1.18以上**
- **Gin** - Webフレームワーク
- **GORM** - ORMライブラリ
- **SQLite** - データベース
- **Air** - ホットリロード (オプション)

### フロントエンド
- **Next.js 14** (App Router)
- **TypeScript**
- **Tailwind CSS**
- **OpenAPI Generator** - APIクライアント自動生成

## セットアップ手順

### 必要な環境
- Go 1.18以上
- Node.js 18以上
- npm または yarn

### 1. リポジトリのクローン

```bash
cd /Users/unamu/Desktop/git/sample/master-api-golang
```

### 2. バックエンドのセットアップ

```bash
cd backend

# 依存パッケージのインストール
go mod tidy

# Airのインストール (ホットリロード用)
go install github.com/cosmtrek/air@latest

# サーバーの起動 (開発モード - Airがインストールされている場合)
air

# または通常起動
go run main.go
```

**注意**: 初回は `go mod tidy` を実行して依存関係を解決してください。Airが見つからない場合は `go run main.go` で起動できます。

サーバーは `http://localhost:8080` で起動します。

### 3. フロントエンドのセットアップ

```bash
cd ../frontend

# 依存パッケージのインストール
npm install

# OpenAPI Generatorでクライアントコードを生成
npm run generate-api

# 開発サーバーの起動
npm run dev
```

フロントエンドは `http://localhost:3000` で起動します。

## 使用方法

### API エンドポイント

#### マスタ一覧取得
```bash
GET http://localhost:8080/api/v1/masters
```

#### マスタ詳細取得
```bash
GET http://localhost:8080/api/v1/masters/{id}
```

#### マスタ作成
```bash
POST http://localhost:8080/api/v1/masters
Content-Type: application/json

{
  "code": "M001",
  "name": "サンプルマスタ",
  "description": "説明",
  "is_active": true
}
```

#### マスタ更新
```bash
PUT http://localhost:8080/api/v1/masters/{id}
Content-Type: application/json

{
  "name": "更新されたマスタ",
  "description": "更新された説明",
  "is_active": true
}
```

#### マスタ削除
```bash
DELETE http://localhost:8080/api/v1/masters/{id}
```

### 管理画面の操作

1. ブラウザで `http://localhost:3000` にアクセス
2. 「新規作成」ボタンでマスタデータを作成
3. テーブルの「編集」ボタンでマスタデータを編集
4. テーブルの「削除」ボタンでマスタデータを削除

## 開発

### API仕様の更新

1. `openapi.yaml` を編集
2. フロントエンドディレクトリで `npm run generate-api` を実行
3. 自動生成されたクライアントコードが `frontend/src/lib/api-client` に配置されます

### データベース

開発環境では SQLite を使用しています。データベースファイルは `backend/master.db` に作成されます。

### ホットリロード

- **バックエンド**: Air を使用してファイル変更時に自動リロード
- **フロントエンド**: Next.js の開発サーバーが自動的にリロード

## プロジェクト構造の詳細

### バックエンド (backend/)

- `main.go` - アプリケーションのエントリーポイント、DB接続、ルーター設定
- `models/master.go` - Masterモデルとリクエスト/レスポンススキーマ
- `handlers/master_handler.go` - CRUD操作のハンドラー実装
- `routes/routes.go` - APIエンドポイントの定義

### フロントエンド (frontend/)

- `src/app/page.tsx` - メインページ (マスタ一覧表示)
- `src/components/MasterList.tsx` - マスタ一覧テーブルコンポーネント
- `src/components/MasterForm.tsx` - マスタ作成/編集フォームコンポーネント
- `src/lib/api-client/` - 自動生成されたAPIクライアント (gitignore対象)

## トラブルシューティング

### CORS エラーが発生する場合

バックエンドの `main.go` でCORS設定を確認してください。デフォルトでは `http://localhost:3000` からのアクセスを許可しています。

### APIクライアントが見つからないエラー

```bash
cd frontend
npm run generate-api
```

を実行してAPIクライアントを生成してください。

### データベースをリセットしたい場合

```bash
cd backend
rm master.db
# サーバーを再起動すると新しいデータベースが作成されます
```

## ライセンス

MIT

## 作者

開発者: unamu
