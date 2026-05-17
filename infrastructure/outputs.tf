output "vercel_project_id" {
  description = "The ID of the created Vercel project"
  value       = vercel_project.main.id
}

output "vercel_project_url" {
  description = "The URL of the Vercel project"
  value       = vercel_project.main.url
}

output "supabase_project_id" {
  description = "The ID of the created Supabase project"
  value       = supabase_project.main.id
}

output "supabase_project_url" {
  description = "The API URL of the Supabase project"
  value       = "https://${supabase_project.main.id}.supabase.co"
}

output "supabase_database_url" {
  description = "The Database Connection URL (Sensitive)"
  value       = supabase_project.main.database_url
  sensitive   = true
}
