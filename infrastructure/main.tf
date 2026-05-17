# ==============================================================================
# Supabase Project
# ==============================================================================

resource "supabase_project" "main" {
  organization_id   = var.supabase_organization_id
  name              = var.supabase_project_name
  database_password = var.supabase_db_password
  region            = var.supabase_region

  lifecycle {
    # データベースパスワードが変更されてもリソースの再作成を行わない
    ignore_changes = [database_password]
  }
}

# ==============================================================================
# Vercel Project
# ==============================================================================

resource "vercel_project" "main" {
  name      = var.vercel_project_name
  framework = "nextjs"

  # GitHub連携
  git_repository = {
    type = "github"
    repo = "${var.github_owner}/${var.github_repo_name}"
  }

  build_command    = "npm run build"
  output_directory = ".next"
  install_command  = "npm install"
  dev_command      = "npm run dev"
}

# Vercel Environment Variables - Supabase Configuration
resource "vercel_project_environment_variable" "supabase_url" {
  project_id = vercel_project.main.id
  key        = "NEXT_PUBLIC_SUPABASE_URL"
  value      = "https://${supabase_project.main.id}.supabase.co"
  target     = ["production", "preview", "development"]
}

resource "vercel_project_environment_variable" "supabase_anon_key" {
  project_id = vercel_project.main.id
  key        = "NEXT_PUBLIC_SUPABASE_ANON_KEY"
  value      = supabase_project.main.anon_key
  target     = ["production", "preview", "development"]
}

resource "vercel_project_environment_variable" "database_url" {
  project_id = vercel_project.main.id
  key        = "DATABASE_URL"
  value      = supabase_project.main.database_url
  target     = ["production"]
}

resource "vercel_project_environment_variable" "direct_url" {
  project_id = vercel_project.main.id
  key        = "DIRECT_URL"
  value      = supabase_project.main.database_url
  target     = ["production"]
}

# ==============================================================================
# GitHub Secrets
# CI/CD (GitHub Actions) 用にSupabaseやVercelの情報をシークレットとして設定
# ==============================================================================

data "github_repository" "main" {
  full_name = "${var.github_owner}/${var.github_repo_name}"
}

resource "github_actions_secret" "supabase_access_token" {
  repository      = data.github_repository.main.name
  secret_name     = "SUPABASE_ACCESS_TOKEN"
  plaintext_value = var.supabase_access_token
}

resource "github_actions_secret" "supabase_project_id" {
  repository      = data.github_repository.main.name
  secret_name     = "SUPABASE_PROJECT_ID"
  plaintext_value = supabase_project.main.id
}

resource "github_actions_secret" "supabase_db_password" {
  repository      = data.github_repository.main.name
  secret_name     = "SUPABASE_DB_PASSWORD"
  plaintext_value = var.supabase_db_password
}
