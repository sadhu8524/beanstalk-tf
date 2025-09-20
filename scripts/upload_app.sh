#!/bin/bash
# Script to upload application ZIP to S3 before Terraform deployment

APP_ZIP="my-app-v1.zip"
S3_BUCKET=$1

if [ -z "$S3_BUCKET" ]; then
  echo "Usage: ./upload_app.sh <s3-bucket-name>"
  exit 1
fi

aws s3 cp $APP_ZIP s3://$S3_BUCKET/$APP_ZIP
echo "Uploaded $APP_ZIP to s3://$S3_BUCKET/$APP_ZIP"
