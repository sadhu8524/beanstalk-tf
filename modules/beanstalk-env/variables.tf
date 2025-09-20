variable "env_name" {}
variable "application_name" {}
variable "solution_stack_name" {}
variable "version_label" {}
variable "settings" {
  type = map(object({
    namespace = string
    name      = string
    value     = string
  }))
  default = {}
}
