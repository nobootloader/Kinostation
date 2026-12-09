# Resource groups
output "resource_group_id" {
  value = azurerm_resource_group.rg.id
}
# Virtual networks
output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

# App service
output "app_name" {
  value = azurerm_linux_web_app.backend.name
}

output "app_url" {
  value = "https://${azurerm_linux_web_app.backend.default_hostname}"
}

# Static site
output "hostname" {
  value = azurerm_static_web_app.frontend.default_host_name
}