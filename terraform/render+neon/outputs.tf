
output "frontend_url" {
  value = render_static_site.frontend.url
}

output "backend_url" {
  value = render_web_service.backend.url
}

output "project_id" {
  value = neon_project.app.id
}

output "dev_host" {
  value = neon_endpoint.production.host
}