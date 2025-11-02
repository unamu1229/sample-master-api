# プロジェクト構造

このプロジェクトは、複数のバックエンド実装を比較するための構成になっています。

## ディレクトリ構成

```
master-api-golang/
│
├── backend-go/              # Golang実装
│   ├── main.go             # エントリーポイント
│   ├── models/             # データモデル
│   ├── handlers/           # リクエストハンドラー
│   ├── routes/             # ルーティング
│   └── go.mod              # Go依存関係
│
├── backend-nestjs/         # NestJS実装 (準備中)
│   ├── src/
│   │   ├── main.ts
│   │   ├── app.module.ts
│   │   ├── masters/        # マスタモジュール
│   │   └── ...
│   ├── package.json
│   └── tsconfig.json
│
├── frontend/               # 共通フロントエンド
│   ├── src/
│   │   ├── app/           # Next.js App Router
│   │   ├── components/    # Reactコンポーネント
│   │   └── lib/           # ライブラリ
│   │       └── api-client/  # 自動生成APIクライアント
│   ├── package.json
│   └── tsconfig.json
│
├── openapi/               # API仕様
│   └── openapi.yaml       # OpenAPI 3.0 仕様書
│
├── docs/                  # ドキュメント
│   ├── README.md         # 詳細ドキュメント
│   └── QUICKSTART.md     # クイックスタート
│
├── setup.sh              # セットアップスクリプト
├── start.sh              # 起動スクリプト (引数: go|nestjs)
├── stop.sh               # 停止スクリプト
└── README.md             # このファイル
```

## バックエンド実装の追加方法

### 1. ディレクトリ作成
```bash
mkdir backend-<tech-name>
cd backend-<tech-name>
```

### 2. API実装
`openapi/openapi.yaml` の仕様に従ってAPIを実装します。

必須エンドポイント：
- `GET /api/v1/masters` - マスタ一覧
- `GET /api/v1/masters/:id` - マスタ詳細
- `POST /api/v1/masters` - マスタ作成
- `PUT /api/v1/masters/:id` - マスタ更新
- `DELETE /api/v1/masters/:id` - マスタ削除
- `GET /health` - ヘルスチェック

### 3. CORS設定
フロントエンド（http://localhost:3000）からのアクセスを許可してください。

### 4. セットアップスクリプトに追加
`setup.sh` にセットアップ処理を追加します。

### 5. 起動スクリプトに追加
`start.sh` に起動処理を追加します。

## フロントエンドとバックエンドの連携

1. **OpenAPI仕様書** (`openapi/openapi.yaml`) がAPI契約となります
2. **OpenAPI Generator** でTypeScriptクライアントを自動生成します
3. フロントエンドは生成されたクライアントを使用してAPIと通信します
4. バックエンドを切り替えても、フロントエンドのコードは変更不要です

## 比較のポイント

### パフォーマンス
- レスポンスタイム
- スループット
- メモリ使用量

### 開発体験
- セットアップの容易さ
- コードの可読性
- デバッグのしやすさ

### 保守性
- テストの書きやすさ
- リファクタリングの容易さ
- エラーハンドリング

### デプロイ
- ビルドサイズ
- 起動時間
- デプロイの複雑さ
