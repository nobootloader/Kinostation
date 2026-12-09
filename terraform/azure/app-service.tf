resource "azurerm_service_plan" "backend" {
  name                = "${var.prefix}-sp"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "F1"
}

resource "azurerm_linux_web_app" "backend" {
  name                = "${var.prefix}-backend"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_service_plan.backend.id
  https_only = true
  public_network_access_enabled = true

  site_config {
  minimum_tls_version = "1.2"
    application_stack {
      node_version = "22-lts"
    }
  }
}