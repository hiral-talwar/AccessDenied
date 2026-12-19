resource "azurerm_user_assigned_identity" "reporting" {
  name                = "id-reporting"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
}

resource "azurerm_role_assignment" "reporting_owner" {
  scope                            = azurerm_resource_group.lab.id
  role_definition_name             = "reader"
  principal_id                     = azurerm_user_assigned_identity.reporting.principal_id
  skip_service_principal_aad_check = true
}

