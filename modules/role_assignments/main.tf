# modules/role_assignments/main.tf
resource "azurerm_role_assignment" "assignments" {
  count = length(var.assignments)

  principal_id         = var.assignments[count.index].principal_id
  role_definition_name = var.assignments[count.index].role_definition_name
  scope                = var.assignments[count.index].scope
}