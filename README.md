Terraform AWS EC2 Automation – Day 2 Task

This project demonstrates how to provision an AWS EC2 instance using Terraform as part of a DevOps learning task.

📌 Objective

Understand AWS core services (EC2, Security Groups, Key Pairs)

Learn Infrastructure as Code (IaC) using Terraform

Automate EC2 instance creation

Validate instance provisioning using Terraform outputs

🛠️ Tools & Technologies Used

AWS (EC2, VPC, Security Groups, Key Pairs)

Terraform

AWS CLI

Windows (PowerShell)

Git & GitHub

🔐 AWS Setup
IAM Configuration

Created an IAM user for automation

Attached policies:

AmazonEC2FullAccess

IAMReadOnlyAccess

Generated Access Key and Secret Key

Configured AWS CLI using:

aws configure

📁 Terraform Project Structure
terraform-day2-clean/
│
├── provider.tf     # AWS provider configuration
├── variables.tf    # Input variables
├── main.tf         # EC2 instance & Security Group
├── outputs.tf     # Output values
└── README.md       # Documentation

🧾 Terraform Configuration Details
Provider

Region: ap-south-1 (Mumbai)

Resources Created

EC2 Instance

Instance Type: t3.micro

AMI: Amazon Linux 2

Key Pair: day2-final

Security Group

Allows SSH (port 22) from 0.0.0.0/0

⚙️ Terraform Workflow
Initialize Terraform
terraform init

Preview Infrastructure Changes
terraform plan

Apply Configuration
terraform apply

Destroy Infrastructure (Cleanup)
terraform destroy

📤 Outputs

After successful deployment, Terraform outputs:

Public IP address of the EC2 instance

Example:

public_ip = "3.111.xxx.xxx"

🔑 SSH Access (Validation)

Connected to the EC2 instance using:

ssh -i day2-final.pem ec2-user@<public_ip>


Note: Proper file permissions were required on Windows for the PEM file.

Key Learnings

Difference between EC2 key pair name and local PEM file

Importance of correct AWS region

Terraform state management

Debugging common EC2 & SSH issues

Importance of clean infrastructure teardown
