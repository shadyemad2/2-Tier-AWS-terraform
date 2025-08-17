# 🌐 2-Tier AWS Infrastructure with Terraform  

This project provisions a **2-Tier AWS architecture** using **Terraform**. It deploys a secure, scalable infrastructure with a public subnet for web servers (front-end) and a private subnet for the database (back-end).  

---

## 🏗️ Architecture Overview
- **VPC** with public & private subnets  
- **Internet Gateway** + **NAT Gateway**  
- **Route Tables** for public & private networking  
- **Security Groups** for restricted access  
- **EC2 (Web/App Tier)** in public subnet  
- **RDS (Database Tier)** in private subnet  
- **Elastic Load Balancer (ALB)** distributing traffic  

---

## 📂 Project Structure
```
├── main.tf              # Main Terraform configuration
├── variables.tf         # Input variables
├── outputs.tf           # Output values
├── providers.tf         # Provider configuration (AWS)
├── modules/             # Reusable Terraform modules
│   ├── vpc/             # VPC & networking setup
│   ├── ec2/             # Web/App EC2 instances
│   ├── rds/             # Database setup
│   └── alb/             # Application Load Balancer
└── README.md            # Documentation
```

---

## 🚀 Deployment Steps
1. Clone the repo:
   ```bash
   git clone https://github.com/shadyemad2/2-Tier-AWS-terraform.git
   cd 2-Tier-AWS-terraform
   ```

2. Initialize Terraform:
   ```bash
   terraform init
   ```

3. Validate configuration:
   ```bash
   terraform validate
   ```

4. Plan infrastructure changes:
   ```bash
   terraform plan
   ```

5. Apply changes to deploy:
   ```bash
   terraform apply -auto-approve
   ```

6. Destroy infrastructure when no longer needed:
   ```bash
   terraform destroy -auto-approve
   ```

---

## 🔑 Variables
Edit `variables.tf` or use `terraform.tfvars` to customize:
- `aws_region` → AWS region (default: `us-east-1`)  
- `vpc_cidr` → CIDR block for VPC  
- `public_subnet_cidrs` → List of public subnet CIDRs  
- `private_subnet_cidrs` → List of private subnet CIDRs  
- `db_username` / `db_password` → Database credentials  

---

## 📤 Outputs
After deployment, Terraform will output:  
- **ALB DNS Name** → Public URL of the application  
- **RDS Endpoint** → Private database connection endpoint  
- **EC2 Public IPs** → Accessible web servers  

---

## ⚡ Key Notes
- Use strong database passwords (never commit secrets).  
- Ensure your IAM user has required permissions for VPC, EC2, RDS, ALB.  
- Best practice: Store backend state in **S3 with DynamoDB locking** for production.  

---

## 📌 Future Enhancements
- Add **Auto Scaling Group (ASG)** for EC2.  
- Add **CloudFront + WAF** for extra security.  
- Automate secrets with **AWS Secrets Manager**.  

---

## 👨‍💻 Author
**Shady Emad**  
DevOps | Cloud | Linux | Kubernetes  

📧 shadyemad.dev@gmail.com  
🔗 [LinkedIn](https://www.linkedin.com/in/shadyemad2) | [GitHub](https://github.com/shadyemad2)  

