provider "aws" {
  region = var.region
}

module "eb_app" {
  source         = "./modules/beanstalk-app"
  app_name       = var.app_name
  description    = var.description
  s3_bucket_name = var.s3_bucket_name
  version_label  = var.version_label
  app_zip_key    = var.app_zip_key
}

module "eb_env" {
  source              = "./modules/beanstalk-env"
  env_name            = var.env_name
  application_name    = module.eb_app.application_name
  solution_stack_name = var.solution_stack_name
  version_label       = var.version_label
  settings = {
    instance_type = {
      namespace = "aws:autoscaling:launchconfiguration"
      name      = "InstanceType"
      value     = "t2.micro"
    },
    env_type = {
      namespace = "aws:elasticbeanstalk:environment"
      name      = "EnvironmentType"
      value     = "LoadBalanced"
    }
  }
}

module "rds" {
  source           = "./modules/rds"
  identifier       = var.db_identifier
  engine           = "mysql"
  instance_class   = "db.t2.micro"
  allocated_storage = 20
  db_name          = var.db_name
  username         = var.db_username
  password         = var.db_password
}

