<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&height=240&color=0:4F46E5,50:2563EB,100:06B6D4&text=NimbusStack&fontColor=ffffff&fontSize=52&fontAlignY=38&desc=Production-Grade%20AWS%20Infrastructure%20as%20Code&descAlignY=58"/>

<br>

<img src="https://readme-typing-svg.demolab.com?font=Poppins&weight=700&size=24&duration=3500&pause=1000&center=true&vCenter=true&width=900&lines=Production-Grade+AWS+Infrastructure;Terraform+%7C+CloudFront+%7C+Auto+Scaling;Secure+%7C+Scalable+%7C+Highly+Available;Built+Following+AWS+Best+Practices"/>

<br><br>

<img src="https://img.shields.io/badge/AWS-Cloud-orange?style=for-the-badge&logo=amazonaws"/>
<img src="https://img.shields.io/badge/Terraform-IaC-623CE4?style=for-the-badge&logo=terraform"/>
<img src="https://img.shields.io/badge/CloudFront-CDN-blue?style=for-the-badge"/>
<img src="https://img.shields.io/badge/RDS-MySQL-527FFF?style=for-the-badge"/>
<img src="https://img.shields.io/badge/AutoScaling-Enabled-success?style=for-the-badge"/>
<img src="https://img.shields.io/badge/CloudWatch-Monitoring-orange?style=for-the-badge"/>
<img src="https://img.shields.io/badge/License-MIT-red?style=for-the-badge"/>

</div>

---

# ☁️ About NimbusStack

**NimbusStack** is a production-inspired **AWS Three-Tier Infrastructure** built entirely with **Terraform**.

Instead of manually provisioning cloud resources, the complete infrastructure is managed as code—making deployments **repeatable, secure, scalable, and version-controlled**.

The project demonstrates how modern cloud infrastructure is designed using AWS networking, automation, monitoring, security, and high-availability best practices.

---

# ✨ Highlights

| Feature | Description |
|---------|-------------|
| ☁️ Infrastructure as Code | Complete AWS environment provisioned using Terraform |
| 🌐 Three-Tier Architecture | Separate Presentation, Application & Database layers |
| ⚖️ High Availability | Application Load Balancer with Auto Scaling Group |
| 🔒 Secure Networking | Public & Private Subnets with least-privilege Security Groups |
| 🌍 Global CDN | CloudFront improves performance and reduces latency |
| 🗄️ Managed Database | Amazon RDS deployed in isolated private subnets |
| 📊 Monitoring | CloudWatch metrics integrated with SNS notifications |
| 💾 Remote State | Terraform State stored securely with state locking |

---

# 🏗️ Architecture

```mermaid
flowchart LR

U((Users))

CF[CloudFront]

ALB[Application Load Balancer]

subgraph App
EC1[EC2]
EC2[EC2]
end

RDS[(Amazon RDS)]

CW[CloudWatch]

SNS[SNS]

U --> CF
CF --> ALB
ALB --> EC1
ALB --> EC2
EC1 --> RDS
EC2 --> RDS
EC1 --> CW
EC2 --> CW
CW --> SNS
```

---

# 🚀 AWS Services

<div align="center">

| Service | Purpose |
|:---------|:--------|
| Amazon VPC | Secure Network |
| Public & Private Subnets | Network Isolation |
| Internet & NAT Gateway | Controlled Internet Access |
| Application Load Balancer | Traffic Distribution |
| EC2 Launch Template | Standardized Compute |
| Auto Scaling Group | Elastic Scaling |
| Amazon RDS | Managed Database |
| CloudFront | Global Content Delivery |
| IAM | Secure Resource Access |
| CloudWatch | Monitoring & Metrics |
| SNS | Email Notifications |
| S3 + DynamoDB | Remote Terraform Backend |

</div>

---

# 🔒 Security by Design

- Private EC2 instances with no direct public exposure
- Amazon RDS deployed in dedicated private database subnets
- Least-privilege IAM roles and Security Groups
- Encrypted remote Terraform state
- Network segmentation using VPC architecture
- Monitoring and alerting through CloudWatch & SNS

---

# ⚡ Deployment

```bash
git clone https://github.com/<username>/NimbusStack.git

terraform init

terraform validate

terraform plan

terraform apply
```

Destroy infrastructure

```bash
terraform destroy
```

---

# 📂 Project Structure

```text
NimbusStack/

├── alb.tf
├── autoscaling.tf
├── cloudfront.tf
├── cloudwatch.tf
├── iam.tf
├── launch-template.tf
├── nat.tf
├── outputs.tf
├── provider.tf
├── rds.tf
├── routes.tf
├── security-groups.tf
├── sns.tf
├── subnets.tf
├── variables.tf
├── vpc.tf
├── user-data.sh
└── README.md
```

---

# 🎯 Skills Demonstrated

<div align="center">

| AWS | DevOps | Infrastructure |
|------|---------|---------------|
| VPC Design | Terraform | Infrastructure as Code |
| CloudFront | Git | Automation |
| Auto Scaling | Linux | Cloud Security |
| IAM | Networking | High Availability |
| RDS | Monitoring | Disaster Recovery |

</div>

---

# 📈 Future Enhancements

- GitHub Actions CI/CD
- AWS WAF
- Route 53
- ACM HTTPS
- ECS / EKS Deployment
- AWS Secrets Manager
- Terraform Modules

---

<div align="center">

### ⭐ Star this repository if you found it useful!

**Built with ❤️ using Terraform & AWS**

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:4F46E5,50:2563EB,100:06B6D4&height=120&section=footer"/>

</div>
