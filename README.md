<div align="center">

# ☁️ AWS Three-Tier Architecture using Terraform

### 🚀 Production-Ready Infrastructure as Code (IaC) on AWS

<p align="center">

<img src="https://readme-typing-svg.demolab.com?font=Poppins&weight=700&size=28&duration=3500&pause=1000&color=00C4FF&center=true&vCenter=true&width=900&lines=AWS+Three-Tier+Architecture;Infrastructure+as+Code+with+Terraform;Auto+Scaling+%7C+CloudFront+%7C+RDS;Production+Ready+Project;DevOps+Portfolio+Project" />

</p>

<p align="center">

<img src="https://img.shields.io/badge/AWS-Cloud-orange?style=for-the-badge&logo=amazonaws"/>
<img src="https://img.shields.io/badge/Terraform-IaC-623CE4?style=for-the-badge&logo=terraform"/>
<img src="https://img.shields.io/badge/CloudFront-CDN-blue?style=for-the-badge"/>
<img src="https://img.shields.io/badge/RDS-MySQL-527FFF?style=for-the-badge"/>
<img src="https://img.shields.io/badge/AutoScaling-Enabled-success?style=for-the-badge"/>
<img src="https://img.shields.io/badge/License-MIT-red?style=for-the-badge"/>

</p>

---

### ⭐ Production Grade AWS Infrastructure Fully Managed using Terraform

</div>

---

# 📖 Project Overview

This project demonstrates a **production-inspired AWS Three-Tier Architecture** built entirely using **Terraform**.

It provisions a secure, scalable, and highly available infrastructure using Infrastructure as Code (IaC), following AWS best practices.

The architecture consists of:

- 🌐 Presentation Layer
- ⚙️ Application Layer
- 🗄️ Database Layer

---

# 🏗️ Architecture

```mermaid
flowchart TD

Users((Users))

Users --> CF[CloudFront]

CF --> ALB[Application Load Balancer]

ALB --> EC21[EC2 Instance]
ALB --> EC22[EC2 Instance]

EC21 --> RDS[(Amazon RDS MySQL)]
EC22 --> RDS

EC21 --> CW[CloudWatch]
EC22 --> CW

CW --> SNS[SNS Notification]

subgraph Public Subnets
ALB
NAT1[NAT Gateway]
NAT2[NAT Gateway]
end

subgraph Private App Subnets
EC21
EC22
end

subgraph Private DB Subnets
RDS
end
```

---

# 🎯 AWS Services Used

| Service | Purpose |
|----------|----------|
| Amazon VPC | Networking |
| Public Subnets | ALB & NAT |
| Private App Subnets | EC2 Instances |
| Private DB Subnets | Amazon RDS |
| Internet Gateway | Internet Access |
| NAT Gateway | Private Internet Access |
| Route Tables | Network Routing |
| Security Groups | Firewall |
| EC2 Launch Template | Auto Scaling Configuration |
| Auto Scaling Group | High Availability |
| Application Load Balancer | Traffic Distribution |
| CloudFront | Global CDN |
| Amazon RDS MySQL | Database |
| CloudWatch | Monitoring |
| SNS | Email Notifications |
| IAM | Secure Permissions |
| S3 | Remote Terraform State |
| DynamoDB | Terraform State Locking |

---

# 📂 Project Structure

```
three-tier-terraform/

│
├── alb.tf
├── autoscaling.tf
├── backend.tf
├── backend-resources.tf
├── cloudfront.tf
├── cloudwatch.tf
├── data.tf
├── iam.tf
├── igw.tf
├── launch-template.tf
├── nat.tf
├── outputs.tf
├── providers.tf
├── rds.tf
├── routes.tf
├── security-groups.tf
├── sns.tf
├── subnets.tf
├── variables.tf
├── versions.tf
├── vpc.tf
├── user-data.sh
│
├── terraform.tfvars
│
└── README.md
```

---

# ☁️ Infrastructure Overview

```
                     Internet
                         │
                         │
                 CloudFront CDN
                         │
                         │
              Application Load Balancer
                   │             │
                   │             │
          EC2 Instance      EC2 Instance
        (Private App)      (Private App)
                   │             │
                   └──────┬──────┘
                          │
                    Amazon RDS MySQL
```

---

# ⚡ Features

✅ Infrastructure as Code

✅ Highly Scalable

✅ Auto Scaling

✅ CloudFront CDN

✅ Secure VPC

✅ Private Application Tier

✅ Private Database Tier

✅ Remote Terraform Backend

✅ DynamoDB State Locking

✅ CloudWatch Monitoring

✅ SNS Notifications

✅ IAM Best Practices

---

# 🔒 Security Features

- Private EC2 Instances
- Private RDS
- Security Groups
- IAM Roles
- Metadata v2 Enabled
- Storage Encryption
- Encrypted Terraform State
- Public Access Blocked on S3
- Database Snapshots Enabled

---

# 🚀 Deployment

Clone Repository

```bash
git clone https://github.com/<your-username>/three-tier-terraform.git
```

Initialize Terraform

```bash
terraform init
```

Validate

```bash
terraform validate
```

Plan

```bash
terraform plan
```

Deploy

```bash
terraform apply
```

Destroy

```bash
terraform destroy
```

---

# 💾 Remote Terraform Backend

This project stores Terraform State remotely.

- Amazon S3
- Versioning Enabled
- Server Side Encryption
- Public Access Blocked
- DynamoDB State Locking

---

# 📊 Monitoring

CloudWatch monitors

- CPU Utilization
- EC2 Health
- Auto Scaling
- RDS Metrics

SNS sends email notifications whenever an alarm is triggered.

---

# 📸 Screenshots

## AWS Architecture

> *(Add architecture image here)*

```
images/architecture.png
```

---

## Terraform Apply

```
images/terraform-apply.png
```

---

## AWS Console

```
images/aws-console.png
```

---

## CloudFront

```
images/cloudfront.png
```

---

## Auto Scaling

```
images/asg.png
```

---

# 📈 Future Improvements

- ECS Deployment
- EKS Migration
- AWS WAF
- ACM HTTPS
- Route53
- CI/CD Pipeline
- GitHub Actions
- Terraform Modules
- AWS Secrets Manager
- AWS Systems Manager

---

# 🛠️ Tech Stack

| Technology | Used |
|------------|------|
| Terraform | ✅ |
| AWS | ✅ |
| EC2 | ✅ |
| VPC | ✅ |
| RDS | ✅ |
| CloudFront | ✅ |
| IAM | ✅ |
| SNS | ✅ |
| CloudWatch | ✅ |
| Auto Scaling | ✅ |

---

# 📊 Terraform Workflow

```text
Write Terraform Code
        │
        ▼
terraform fmt
        │
        ▼
terraform validate
        │
        ▼
terraform plan
        │
        ▼
terraform apply
        │
        ▼
AWS Infrastructure Created
```

---

# 🌟 Highlights

- Production Inspired Architecture
- Fully Automated Infrastructure
- Infrastructure as Code
- Secure Networking
- High Availability
- Auto Scaling
- CloudFront CDN
- Remote Backend
- Disaster Recovery
- Snapshot Enabled

---

# 👨‍💻 Author

### Harsh

DevOps & Cloud Engineer

AWS | Terraform | Linux | Docker | Kubernetes | CI/CD

---

<div align="center">

### ⭐ If you found this project useful, please consider giving it a Star!

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:00C6FB,100:005BEA&height=120&section=footer"/>

</div>
