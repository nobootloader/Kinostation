resource "render_static_site" "frontend" {
  name          = local.frontend_name
  repo_url      = var.github_repo
  build_command = "npm install && npm run build"

  branch         = var.branch
  publish_path   = "dist"
  root_directory = "src"
  auto_deploy    = true
  environment_id = render_project.kinostation.environments["production"].id

  routes = [
    {
      source      = "/*"
      destination = "/index.html"
      type        = "rewrite"
    }
  ]
  env_vars = {
    VITE_API_URL = {
      value = render_web_service.backend.url
    }

    VITE_TMDB_API_MOVIES_URL = {
      value = "https://api.themoviedb.org/3/search/movie"
    }

    VITE_TMDB_API_KEY = {
      value = var.tmdb_api_key
    }
  }

  previews = {
    generation = "automatic"
  }


}
