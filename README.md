# Project 03: AWS Infrastructure Automation Using Terraform and GitHub Actions

## 1. Project Overview

This project demonstrates automated AWS infrastructure provisioning using Terraform and GitHub Actions.

The infrastructure is deployed in the AWS Mumbai region (`ap-south-1`). Terraform modules are used to organize networking and compute resources. GitHub Actions automates Terraform formatting, initialization, validation, and planning using AWS OIDC authentication.

## 2. Technologies Used

- AWS
- Terraform
- Git and GitHub
- GitHub Actions
- AWS IAM and OIDC
- Amazon S3
- Amazon EC2
- Amazon VPC
- Nginx

## 3. AWS Infrastructure

The project provisions:

- Custom VPC
- Two public subnets
- Internet Gateway
- Public route table and associations
- Security group
- EC2 instance
- Elastic IP
- Application S3 bucket
- IAM role and instance profile

## 4. Terraform Modules

The project uses reusable Terraform modules:

- `modules/networking` – VPC, subnets, Internet Gateway, route table, and security group.
- `modules/compute` – EC2 instance, Elastic IP, IAM role, and instance profile.

## 5. Remote State Management

Terraform state is stored in an Amazon S3 bucket.

- Remote state bucket: `project03-205558941690-tfstate`
- State key: `project03/dev/terraform.tfstate`
- Encryption enabled
- Versioning enabled
- S3 native state locking enabled

## 6. Application Deployment

EC2 User Data automatically installs and starts Nginx.

Application URL:

http://15.206.243.218

## 7. GitHub Actions CI/CD

The GitHub Actions workflow performs:

1. Checkout source code.
2. Authenticate with AWS using OIDC.
3. Set up Terraform.
4. Check Terraform formatting.
5. Initialize Terraform.
6. Validate Terraform configuration.
7. Generate Terraform execution plan.
8. Upload the Terraform plan as a workflow artifact.

The current workflow is Plan-only. Terraform Apply will be added after the required reviewer approval gate is configured.

## 8. Security

- AWS authentication through GitHub OIDC.
- No AWS access keys stored in GitHub repository secrets.
- S3 encryption enabled.
- S3 versioning enabled.
- S3 public access blocked.
- EC2 IAM role configured.
- IMDSv2 required for EC2.

## 9. Validation Results

- Terraform formatting: Passed
- Terraform initialization: Passed
- Terraform validation: Passed
- Terraform plan: Passed
- AWS OIDC authentication: Passed
- Infrastructure deployment: Successful
- Nginx application: Running
- Remote state: Verified

Latest Terraform plan reported:

`No changes. Your infrastructure matches the configuration.`

## 10. Repository Structure

```text
Project-03-Terraform-GitHub-Actions/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── backend/
│   └── bootstrap/
├── modules/
│   ├── networking/
│   └── compute/
├── provider.tf
├── variables.tf
├── main.tf
├── outputs.tf
├── backend.tf
├── s3.tf
├── terraform.tfvars.example
├── .gitignore
├── .gitattributes
└── README.md
```

## 11. Conclusion

This project demonstrates Infrastructure as Code using Terraform and automated Terraform validation and planning through GitHub Actions with secure AWS OIDC authentication.