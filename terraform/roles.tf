resource "azurerm_user_assigned_identity" "reporting" {
  name                = "id-reporting"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
}

resource "azurerm_role_assignment" "reporting_owner" {
  scope                            = azurerm_resource_group.lab.id
  role_definition_name             = "Owner"
  principal_id                     = azurerm_user_assigned_identity.reporting.principal_id
  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "reporting_contributor" {
  scope                            = data.azurerm_subscription.current.id
  role_definition_name             = "Contributor"
  principal_id                     = azurerm_user_assigned_identity.reporting.principal_id
  skip_service_principal_aad_check = true
}