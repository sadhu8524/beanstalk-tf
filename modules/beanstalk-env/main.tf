resource "aws_elastic_beanstalk_environment" "this" {
  name                = var.env_name
  application         = var.application_name
  solution_stack_name = var.solution_stack_name
  version_label       = var.version_label

  dynamic "setting" {
    for_each = var.settings
    content {
      namespace = setting.value.namespace
      name      = setting.value.name
      value     = setting.value.value
    }
  }
}
