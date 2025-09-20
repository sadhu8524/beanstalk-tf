variable "identifier" {}
variable "engine" {}
variable "instance_class" {}
variable "allocated_storage" {}
variable "db_name" {}
variable "username" {}
variable "password" {}
variable "skip_final_snapshot" {
  type    = bool
  default = true
}
