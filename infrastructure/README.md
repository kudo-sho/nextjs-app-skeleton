# Infrastructure Configuration

このディレクトリは、プロジェクトのインフラストラクチャ（Vercel, Supabase, GitHub）をTerraformを用いて一元管理するための設定を含んでいます。

## 前提条件

Terraform (v1.5以上) がインストールされていること。
各サービスのAPIトークンが発行されていること。

## 必要な環境変数・変数

実行の前に、認証情報やシークレットを環境変数 `TF_VAR_xxx` の形式でエクスポートするか、`terraform.tfvars` ファイルを作成して設定する必要があります。

**`.env.local` などのローカル環境設定と混同しないようにしてください。これはインフラ構築用のシークレットです。**

```bash
# Vercel
export TF_VAR_vercel_api_token="your-vercel-api-token"

# Supabase
export TF_VAR_supabase_access_token="your-supabase-access-token"
export TF_VAR_supabase_organization_id="your-supabase-org-id"
export TF_VAR_supabase_db_password="your-secure-database-password"

# GitHub
export TF_VAR_github_token="your-github-personal-access-token"
export TF_VAR_github_owner="your-github-username-or-org"
```

※ `terraform.tfvars` に記述する場合は、このファイルがGitにコミットされないように注意してください（ルートの `.gitignore` により自動的に無視される設定にするのがベストです）。

## 実行手順

### 1. 初期化

Terraformプロバイダープラグインをダウンロードします。

```bash
terraform init
```

### 2. 計画 (Plan)

適用前に、どのような変更が加えられるかを確認します。

```bash
terraform plan
```

### 3. 適用 (Apply)

リソースを作成・変更・削除します。

```bash
terraform apply
```

## 管理対象リソース

1. **Supabase プロジェクト**:
   - `ap-northeast-1` (東京リージョン) に新規プロジェクトを作成。
2. **Vercel プロジェクト**:
   - Next.js フレームワークでのプロジェクト作成。
   - GitHubリポジトリとの連携。
   - Supabaseの接続情報 (`NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `DATABASE_URL`, `DIRECT_URL`) を自動で環境変数として設定。
3. **GitHub リポジトリ シークレット**:
   - CI/CDパイプライン（Actions）でSupabaseのマイグレーション等を行うために必要な変数をGitHub Secretsに自動設定。
