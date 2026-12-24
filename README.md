# Highly Available Web Application Using Terraform

## Project Overview

This project defines a highly available web application infrastructure on AWS using Terraform.

The architecture uses Amazon EC2, an Application Load Balancer, and an Auto Scaling Group across two Availability Zones.

**Current Status:** Terraform configuration completed and validated locally. AWS deployment and failure-recovery testing are pending.

## Technologies Used

- Terraform
- AWS EC2
- Application Load Balancer
- Auto Scaling Group
- Amazon VPC
- Security Groups
- Amazon Linux 2023
- Nginx

## Architecture

Internet
    |
Application Load Balancer
    |
Target Group
    |
Auto Scaling Group
    |
    |------------------|
    |                  |
EC2 Instance 1     EC2 Instance 2
Availability Zone A Availability Zone B

## Features

- Infrastructure as Code using Terraform
- Custom VPC
- Two public subnets across different Availability Zones
- Internet Gateway and routing
- Security groups for ALB and EC2
- EC2 Launch Template
- Automated Nginx installation using user data
- Application Load Balancer
- HTTP health checks
- Auto Scaling Group configured for two instances

## Project Files

- `provider.tf`: AWS provider configuration
- `vpc.tf`: VPC and subnet definitions
- `network.tf`: Internet Gateway and route tables
- `security-groups.tf`: Network security rules
- `launch-template.tf`: EC2 launch configuration
- `userdata.sh`: Nginx installation and website setup
- `alb.tf`: Load Balancer and target group
- `autoscaling.tf`: Auto Scaling Group
- `outputs.tf`: Infrastructure outputs

## Local Validation

Initialize Terraform:

```bash
terraform init
```

Format configuration:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

## Deployment

Deployment to AWS is planned after reviewing estimated costs and configuring billing alerts.

The following commands will be used after AWS authentication is configured:

```bash
terraform plan
terraform apply
```

## Testing Plan

1. Access the application using the ALB DNS name.
2. Verify that both EC2 instances are healthy.
3. Terminate one EC2 instance.
4. Observe Auto Scaling launch a replacement instance.
5. Verify application availability during recovery.

## Cleanup

After testing:

```bash
terraform destroy
```

Verify that all billable resources have been removed.

## Project Status

- [x] Terraform configuration created
- [x] Local validation completed
- [ ] AWS infrastructure deployed
- [ ] Application tested
- [ ] EC2 failure and recovery tested
- [ ] Infrastructure destroyed after testing