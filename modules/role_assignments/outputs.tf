# modules/role_assignments/outputs.tf
output "assignment_ids" {
  description = "IDs of the role assignments"
  value       = azurerm_role_assignment.assignments[*].id
}