# マスタ管理システム - バックエンド比較プロジェクト

同じAPI仕様に対して、異なる技術スタックで実装されたバックエンドを比較するプロジェクトです。
フロントエンドは共通で、OpenAPI Generatorで自動生成されたTypeScriptクライアントを使用します。

## プロジェクト構成

```
master-api-golang/
├── backend-go/          # Golang (Gin + GORM) 実装
├── backend-nestjs/      # NestJS (TypeScript) 実装
├── backend-laravel/     # Laravel (PHP) 実装
├── frontend/            # Next.js 管理画面 (共通)
├── openapi/             # OpenAPI 3.0 仕様書 (共通)
├── docs/                # ドキュメント
│   ├── README.md       # 詳細ドキュメント
│   └── QUICKSTART.md   # クイックスタート
├── setup.sh            # セットアップスクリプト
├── start.sh            # 起動スクリプト
└── stop.sh             # 停止スクリプト
```

## バックエンド実装比較

| 項目 | Golang (Gin) | NestJS | Laravel |
|------|--------------|--------|---------|
| 言語 | Go 1.18+ | TypeScript 5.0+ | PHP 8.1+ |
| フレームワーク | Gin | NestJS | Laravel |
| ORM | GORM | TypeORM | Eloquent |
| DB | SQLite | SQLite | SQLite |
| 特徴 | 高速・軽量 | エンタープライズ | エレガント |
| ステータス | ✅ 完成 | ✅ 完成 | ✅ 完成 |

## 技術スタック

### 共通フロントエンド
- **Next.js 14** (App Router)
- **TypeScript**
- **Tailwind CSS**
- **OpenAPI Generator** - APIクライアント自動生成

### バックエンド - Golang
- **Go 1.18+**
- **Gin** - Webフレームワーク
- **GORM** - ORMライブラリ
- **SQLite** - データベース

### バックエンド - NestJS
- **Node.js 18+**
- **NestJS 10** - Progressive Node.js フレームワーク
- **TypeORM** - ORMライブラリ
- **SQLite** - データベース
- **class-validator** - バリデーション

### バックエンド - Laravel
- **PHP 8.1+**
- **Laravel 10** - PHPフレームワーク
- **Eloquent ORM** - Laravel標準ORM
- **SQLite** - データベース
- **Form Requests** - バリデーション

## クイックスタート

### 1. セットアップ

```bash
# すべてのバックエンドとフロントエンドをセットアップ
./setup.sh

# または個別にセットアップ
cd backend-go && go mod tidy && cd ..
cd frontend && npm install && npm run generate-api && cd ..
```

### 2. 起動

**Golang バックエンドで起動:**
```bash
# 起動スクリプトを使用
./start.sh go

# または手動起動
# ターミナル1
cd backend-go && go run main.go

# ターミナル2
cd frontend && npm run dev
```

**NestJS バックエンドで起動:**
```bash
# 起動スクリプトを使用
./start.sh nestjs

# または手動起動
# ターミナル1
cd backend-nestjs && npm run start:dev

# ターミナル2
cd frontend && npm run dev
```

**Laravel バックエンドで起動:**
```bash
# 起動スクリプトを使用
./start.sh laravel

# または手動起動
# ターミナル1
cd backend-laravel && php artisan serve --host=0.0.0.0 --port=8080

# ターミナル2
cd frontend && npm run dev
```

### 3. アクセス

- **管理画面**: http://localhost:3000
- **API (すべて)**: http://localhost:8080

## API エンドポイント

すべてのバックエンドは同じOpenAPI仕様に準拠しています。

```
GET    /api/v1/masters      # マスタ一覧取得
GET    /api/v1/masters/:id  # マスタ詳細取得
POST   /api/v1/masters      # マスタ作成
PUT    /api/v1/masters/:id  # マスタ更新
DELETE /api/v1/masters/:id  # マスタ削除
GET    /health              # ヘルスチェック
```

## ドキュメント

詳細なドキュメントは `docs/` ディレクトリにあります：

- [詳細ドキュメント](./docs/README.md)
- [クイックスタートガイド](./docs/QUICKSTART.md)

## 開発

### API仕様の更新

1. `openapi/openapi.yaml` を編集
2. フロントエンドでクライアントコードを再生成
```bash
cd frontend
npm run generate-api
```

### 新しいバックエンド実装の追加

1. `backend-<tech-name>` ディレクトリを作成
2. `openapi/openapi.yaml` に従ってAPIを実装
3. `setup.sh` と `start.sh` にセットアップ・起動処理を追加

## パフォーマンス比較 (TODO)

各バックエンド実装のパフォーマンス比較を追加予定。

## ライセンス

MIT

## 作者

開発者: unamu
