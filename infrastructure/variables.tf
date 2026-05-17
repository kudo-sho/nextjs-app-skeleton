# ==============================================================================
# Vercel Configuration
# ==============================================================================

variable "vercel_api_token" {
  type        = string
  description = "Vercel API Token for authentication"
  sensitive   = true
}

variable "vercel_project_name" {
  type        = string
  description = "The name of the Vercel project"
  default     = "nextjs-app-skeleton"
}

# ==============================================================================
# Supabase Configuration
# ==============================================================================

variable "supabase_access_token" {
  type        = string
  description = "Supabase Personal Access Token"
  sensitive   = true
}

variable "supabase_organization_id" {
  type        = string
  description = "Supabase Organization ID"
}

variable "supabase_project_name" {
  type        = string
  description = "The name of the Supabase project"
  default     = "nextjs-app-skeleton-prod"
}

variable "supabase_db_password" {
  type        = string
  description = "Password for the Supabase database (must be strong)"
  sensitive   = true
}

variable "supabase_region" {
  type        = string
  description = "Region to deploy Supabase project"
  default     = "ap-northeast-1" # Tokyo
}

# ==============================================================================
# GitHub Configuration
# ==============================================================================

variable "github_token" {
  type        = string
  description = "GitHub Personal Access Token"
  sensitive   = true
}

variable "github_owner" {
  type        = string
  description = "GitHub Organization or User name (owner of the repo)"
}

variable "github_repo_name" {
  type        = string
  description = "Name of the GitHub repository"
  default     = "nextjs-app-skeleton"
}
