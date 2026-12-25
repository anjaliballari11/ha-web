# Highly Available Web Application Using Terraform on AWS

## Project Overview

This project demonstrates how to deploy a highly available web application on AWS using Terraform.

The infrastructure runs Nginx web servers on Amazon EC2 instances across two Availability Zones.

An Application Load Balancer distributes incoming HTTP traffic, while an Auto Scaling Group maintains the required number of EC2 instances and replaces unhealthy instances automatically.

## Technologies Used

- Terraform
- Amazon Web Services (AWS)
- Amazon EC2
- Application Load Balancer (ALB)
- Auto Scaling Group (ASG)
- Amazon VPC
- Security Groups
- Amazon Linux 2023
- Nginx
- Git and GitHub

## Architecture

Internet Users
       |
       v
Application Load Balancer
       |
       v
    Target Group
       |
       v
 Auto Scaling Group
       |
       +--------------------+
       |                    |
       v                    v
 EC2 Instance 1        EC2 Instance 2
 ap-south-1a           ap-south-1b
       |                    |
       +--------------------+
                |
                v
          AWS VPC Network

## Infrastructure Configuration

| Component | Configuration |
|-----------|---------------|
| AWS Region | ap-south-1 (Mumbai) |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Availability Zones | ap-south-1a, ap-south-1b |
| EC2 Instance Type | t3.micro |
| Desired Capacity | 2 |
| Minimum Capacity | 2 |
| Maximum Capacity | 2 |
| Operating System | Amazon Linux 2023 |
| Web Server | Nginx |
| ALB Listener | HTTP Port 80 |
| Health Check | HTTP / |

## Terraform Project Structure

- `provider.tf` - AWS provider configuration
- `vpc.tf` - VPC and subnets
- `network.tf` - Internet Gateway and routing
- `security-groups.tf` - ALB and EC2 security groups
- `launch-template.tf` - EC2 launch template
- `userdata.sh` - Nginx installation and webpage
- `alb.tf` - Application Load Balancer and Target Group
- `autoscaling.tf` - Auto Scaling Group
- `outputs.tf` - Terraform outputs

## Deployment Steps

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Format Terraform Code

```bash
terraform fmt
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Preview Infrastructure

```bash
terraform plan
```

### 5. Deploy Infrastructure

```bash
terraform apply
```

### 6. Get Website URL

```bash
terraform output -raw website_url
```

## High Availability Testing

The following tests were successfully performed:

1. Deployed two EC2 instances across separate Availability Zones.
2. Verified that both instances passed their health checks.
3. Accessed the Nginx website through the Application Load Balancer.
4. Manually terminated one EC2 instance.
5. Verified that Auto Scaling launched a replacement instance.
6. Confirmed that the replacement became healthy.
7. Verified that two healthy targets were available after recovery.

## Project Screenshots
## Project Screenshots

The following screenshots document the AWS infrastructure,
web application deployment, and high-availability testing.

### 1. Working Website

![Working Website](screenshots/01-working-website.png)

### 2. EC2 Instances Across Two Availability Zones

![EC2 Instances](screenshots/02-ec2-instances.png)

### 3. Healthy Application Load Balancer Targets

![Healthy ALB Targets](screenshots/03-healthy-targets.png)

### 4. Auto Scaling Recovery

![Auto Scaling Recovery](screenshots/05-autoscaling-replacement.png)

## Infrastructure Cleanup

After completing the tests, the AWS infrastructure was destroyed using:

```bash
terraform destroy
```

Cleanup was verified using:

```bash
terraform state list
```

The AWS Console was also checked to confirm that no project EC2 instances, Auto Scaling Groups, or Application Load Balancers remained running.

## Key Learnings

- Infrastructure as Code using Terraform
- AWS VPC networking and subnet configuration
- Deploying EC2 instances across Availability Zones
- Application Load Balancer configuration
- Auto Scaling Group health checks and recovery
- IAM permissions and service-linked roles
- Terraform state management
- AWS cost monitoring and infrastructure cleanup

## Author

Anjali S Ballari

GitHub: https://github.com/anjaliballari11