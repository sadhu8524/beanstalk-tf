output "beanstalk_env_url" {
  value = module.eb_env.env_url
}

output "rds_endpoint" {
  value = module.rds.db_endpoint
}
