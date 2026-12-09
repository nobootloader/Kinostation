

locals {
  api_token_var = "AZURE_STATIC_WEB_APPS_API_TOKEN"
  repository    = "kinostation"
  app_secrets = {
    REACT_APP_API_URL               = "https://${azurerm_linux_web_app.backend.default_hostname}"
    REACT_APP_FRONT_URL             = "https://${azurerm_static_web_app.frontend.default_host_name}"
    REACT_APP_TMDB_API_KEY          = var.react_app_tmdb_api_key
    AZURE_STATIC_WEB_APPS_API_TOKEN = azurerm_static_web_app.frontend.api_key
  }

}

resource "azurerm_static_web_app" "frontend" {
  name                = "${var.prefix}-frontend"
  location            = "eastasia"
  resource_group_name = azurerm_resource_group.rg.name
  sku_tier            = "Free"
  sku_size            = "Free"
}

resource "github_repository_file" "workflow" {
  repository = local.repository
  branch     = "main"
  file       = ".github/workflows/azure-static-web-app.yml"
  content = templatefile("./azure-static-web-app.tpl",
    {
      app_location     = "src"
      api_location     = ""
      output_location  = "build"
      api_token_var    = local.api_token_var
      app_secret_names = keys(local.app_secrets)
    }
  )
  commit_message      = "Add Azure Static Web App deployment workflow"
  overwrite_on_create = true

  depends_on = [
    github_actions_secret.app
  ]
}

resource "github_actions_secret" "app" {
  for_each = local.app_secrets

  repository  = local.repository
  secret_name = each.key
  value       = each.value
}