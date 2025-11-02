# NestJS マスタ管理API

NestJS + TypeORM + SQLite で実装したマスタ管理APIです。

## 技術スタック

- **NestJS 10** - Progressive Node.js フレームワーク
- **TypeORM** - TypeScript ORM
- **SQLite** - データベース
- **class-validator** - バリデーション
- **class-transformer** - データ変換

## セットアップ

```bash
# 依存パッケージのインストール
npm install

# 開発サーバーの起動
npm run start:dev

# 本番ビルド
npm run build
npm run start:prod
```

## API エンドポイント

- `GET /api/v1/masters` - マスタ一覧取得
- `GET /api/v1/masters/:id` - マスタ詳細取得
- `POST /api/v1/masters` - マスタ作成
- `PUT /api/v1/masters/:id` - マスタ更新
- `DELETE /api/v1/masters/:id` - マスタ削除
- `GET /health` - ヘルスチェック

## プロジェクト構造

```
src/
├── main.ts              # エントリーポイント
├── app.module.ts        # ルートモジュール
├── health/              # ヘルスチェック
│   └── health.controller.ts
└── masters/             # マスタモジュール
    ├── masters.module.ts
    ├── masters.controller.ts
    ├── masters.service.ts
    ├── entities/
    │   └── master.entity.ts
    └── dto/
        ├── create-master.dto.ts
        └── update-master.dto.ts
```

## 特徴

- **TypeScript** による型安全な開発
- **デコレータ** ベースの宣言的なコーディング
- **依存性注入** による疎結合な設計
- **バリデーション** の自動適用
- **エラーハンドリング** の統一的な処理
- **ホットリロード** 対応

## テスト

```bash
# ユニットテスト
npm run test

# E2Eテスト
npm run test:e2e

# カバレッジ
npm run test:cov
```
