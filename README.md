# ☁️ What Is My Time: High-Availability AWS Architecture

A 3-Tier Web Application deployed using **Terraform** on AWS. This project demonstrates Infrastructure as Code (IaC) principles, utilizing Auto Scaling Groups and Load Balancers to create a self-healing, resilient architecture.

![Architecture Diagram](./architecture.png)

## 🏗️ Architecture
* **Infrastructure as Code:** Terraform
* **Compute:** EC2 (Launch Templates)
* **Networking:** VPC, Public/Private Subnets, NAT Gateway (Multi-AZ)
* **Scaling:** Application Load Balancer (ALB) + Auto Scaling Group (ASG)
* **Security:** Chained Security Groups (ALB -> App)

## 🚀 How It Works
1.  The **Load Balancer** listens on Port 80.
2.  Traffic is forwarded to a Target Group managed by an **Auto Scaling Group**.
3.  The ASG launches instances in **Private Subnets** across multiple Availability Zones.
4.  The application (PHP) returns the current time and the **Private IP** of the server processing the request, proving the load balancing logic.

## 🛠️ Deployment
```bash
# 1. Initialize Terraform
terraform init

# 2. Build the infrastructure
terraform apply -auto-approve

# 3. Output
# Click the 'website_url' link printed at the end!