# modules/role_assignments/variables.tf
variable "assignments" {
  description = "List of role assignments to create"
  type = list(object({
    principal_id         = string
    role_definition_name = string
    scope                = string
  }))
  default = []
}