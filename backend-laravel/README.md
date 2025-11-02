# Laravel マスタ管理API

Laravel + Eloquent ORM + SQLite で実装したマスタ管理APIです。

## 技術スタック

- **Laravel 10** - PHPフレームワーク
- **Eloquent ORM** - Laravel標準ORM
- **SQLite** - データベース
- **API Resources** - データ変換
- **Form Requests** - バリデーション

## セットアップ

### 必要な環境
- PHP 8.1以上
- Composer

### インストール

```bash
# 依存パッケージのインストール
composer install

# .envファイルの作成
cp .env.example .env

# アプリケーションキーの生成
php artisan key:generate

# データベースファイルの作成
touch database/master.sqlite

# マイグレーションの実行
php artisan migrate

# 開発サーバーの起動
php artisan serve --host=0.0.0.0 --port=8080
```

## API エンドポイント

- `GET /api/v1/masters` - マスタ一覧取得
- `GET /api/v1/masters/{id}` - マスタ詳細取得
- `POST /api/v1/masters` - マスタ作成
- `PUT /api/v1/masters/{id}` - マスタ更新
- `DELETE /api/v1/masters/{id}` - マスタ削除
- `GET /health` - ヘルスチェック

## プロジェクト構造

```
app/
├── Http/
│   ├── Controllers/
│   │   ├── MasterController.php    # マスタコントローラー
│   │   └── HealthController.php    # ヘルスチェック
│   ├── Requests/
│   │   ├── StoreMasterRequest.php  # 作成バリデーション
│   │   └── UpdateMasterRequest.php # 更新バリデーション
│   └── Resources/
│       └── MasterResource.php       # レスポンス変換
├── Models/
│   └── Master.php                   # Eloquentモデル
└── Providers/
    └── AppServiceProvider.php

database/
└── migrations/
    └── 2024_01_01_000000_create_masters_table.php

routes/
└── api.php                          # APIルート定義
```

## 特徴

- **Eloquent ORM** による直感的なDB操作
- **API Resources** で一貫したレスポンス形式
- **Form Requests** による自動バリデーション
- **Route Model Binding** で簡潔なコード
- **CORS** 対応
- **RESTful** なAPI設計

## Artisanコマンド

```bash
# マイグレーション
php artisan migrate
php artisan migrate:rollback
php artisan migrate:fresh

# ルート一覧
php artisan route:list

# キャッシュクリア
php artisan cache:clear
php artisan config:clear

# テスト
php artisan test
```

## Laravel の哲学

- **表現力** - 美しく読みやすいコード
- **規約より設定** - 一般的なタスクを簡単に
- **開発者の幸せ** - エレガントな構文
