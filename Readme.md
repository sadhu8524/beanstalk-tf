# Terraform AWS Elastic Beanstalk

This repository contains a modular Terraform setup for deploying an **Elastic Beanstalk application** with optional **RDS database**. It includes a **GitHub Actions workflow** for CI/CD.

## Features
- Modular Terraform (app, environment, RDS)
- Multi-environment support (dev/prod)
- Blue/Green deployment ready
- GitHub Actions CI/CD workflow
- S3 upload script for app versions

## Usage
1. Upload your application ZIP to S3:
```bash
./scripts/upload_app.sh <s3-bucket-name>
