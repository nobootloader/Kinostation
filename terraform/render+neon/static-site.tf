resource "render_static_site" "frontend" {
  name          = local.frontend_name
  repo_url      = var.github_repo
  build_command = "npm install && npm run build"

  branch         = var.branch
  publish_path   = "build"
  root_directory = ""
  auto_deploy    = true
  environment_id = render_project.kinostation.environments["production"].id
  env_vars = {
    REACT_APP_API_URL = {
      value = render_web_service.backend.url
    }

    REACT_APP_TMDB_API_MOVIES_URL = {
      value = "https://api.themoviedb.org/3/search/movie"
    }

    REACT_APP_TMDB_API_KEY = {
      value = var.react_app_tmdb_api_key
    }
  }

  previews = {
    generation = "automatic"
  }


}
