resource "render_web_service" "backend" {
  name               = local.backend_name
  plan               = "free"
  region             = "singapore"
  start_command      = "npm start"
  pre_deploy_command = "echo 'hello world'"
  root_directory     = "server"
  environment_id     = render_project.kinostation.environments["production"].id
  runtime_source = {
    native_runtime = {
      auto_deploy    = true
      branch         = var.branch
      build_command  = "npm install"
      root_directory = "server"
      repo_url       = var.github_repo
      runtime        = "node"
    }
  }

  env_vars = {
    DATABASE_URL = {
      value = var.database_connection_string
    }

    NODE_ENV = {
      value = var.environment
    }
    TMDB_API_KEY = {
      value = var.tmdb_api_key
    }
    JWT_SECRET_KEY = {
      value = var.jwt_key
    }
    JWT_REFRESH_SECRET_KEY = {
      value = var.jwt_refresh_key
    }
    APP_PORT = {
      value = var.app_port
    }
  }
}
