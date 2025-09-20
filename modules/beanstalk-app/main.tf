resource "aws_elastic_beanstalk_application" "this" {
  name        = var.app_name
  description = var.description
}

resource "aws_s3_bucket" "app_versions" {
  bucket = var.s3_bucket_name
  acl    = "private"
}

resource "aws_elastic_beanstalk_application_version" "this" {
  name        = var.version_label
  application = aws_elastic_beanstalk_application.this.name
  bucket      = aws_s3_bucket.app_versions.bucket
  key         = var.app_zip_key

  depends_on = [aws_s3_bucket.app_versions]
}
