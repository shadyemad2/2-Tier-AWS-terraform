# 🌐 2-Tier AWS Infrastructure with Terraform  

This project provisions a **2-Tier AWS architecture** using **Terraform**. It deploys a secure, scalable infrastructure with a public subnet for web servers (front-end) and a private subnet for the database (back-end).  

<img width="878" height="574" alt="Screenshot (935)" src="https://github.com/user-attachments/assets/122a7780-833c-42f8-87cc-740882eb605e" />

<img width="1860" height="977" alt="website" src="https://github.com/user-attachments/assets/759fc34a-7719-4ff3-89b1-87b962b01aee" />


---

## 🏗️ AWS 2-Tier Architecture Components

- **VPC** with public & private subnets  
- **Internet Gateway (IGW)** for public access  
- **NAT Gateway** for private subnet outbound internet  
- **Route Tables** for public & private networking  
- **Security Groups** with restricted inbound/outbound rules  
- **EC2 (Web/App Tier)** deployed in public subnet  
- **RDS (Database Tier)** deployed in private subnet  
- **Elastic Load Balancer (ALB)** distributing traffic across EC2  
- **AWS WAF** integrated with ALB to protect against web exploits (SQLi, XSS, bad bots, etc.)

- **صشب

---

## 📂 Project Structure
```
├── main.tf              # Main Terraform configuration
├── variables.tf         # Input variables
├── outputs.tf           # Output values
├── providers.tf         # Provider configuration (AWS)
├── backend.tf           # Remote backend configuration (S3 + DynamoDB)
├── modules/             # Reusable Terraform modules
│   ├── vpc/             # VPC & networking setup
│   ├── ec2/             # Web/App EC2 instances
│   ├── rds/             # Database setup
│   ├── alb/             # Application Load Balancer
│   ├── autoscaling/     # Auto Scaling Group config
│   ├── sg/              # Security Groups
│   └── waf/             # Web Application Firewall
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


## ⚡ Key Notes
- Use strong database passwords (never commit secrets).  
- Ensure your IAM user has required permissions for VPC, EC2, RDS, ALB.  
- Best practice: Store backend state in **S3 with DynamoDB locking** for production.  

---

##  AWS Resources
**Security Groups**
<img width="1617" height="710" alt="sg" src="https://github.com/user-attachments/assets/e2520dc0-4042-4434-bde7-a092c0e1e719" />

**LOAD Balancer**
<img width="1824" height="787" alt="alb" src="https://github.com/user-attachments/assets/f79c800f-924b-4b20-8f4c-cd128b5c8cbb" />

**Target Group**
<img width="1533" height="724" alt="targetgroup" src="https://github.com/user-attachments/assets/51a17abe-1a21-4796-b2b1-167ce6daadf6" />
<img width="1533" height="724" alt="targetgroup" src="https://github.com/user-attachments/assets/64bb2cd3-50ee-4108-8a7e-67c4afd13ea6" />

**RDS**
<img width="1507" height="816" alt="rds" src="https://github.com/user-attachments/assets/1922d89b-6ca6-4cbd-9816-e3c977ff6f39" />

**WAF-ACL**
<img width="1835" height="750" alt="waf-acl" src="https://github.com/user-attachments/assets/4858e217-a831-449a-a603-f4f444139fd8" />


---

## 👨‍💻 Author
**Shady Emad**  
DevOps | Cloud | Linux | Kubernetes  

📧 shadyemad.dev@gmail.com  
🔗 [LinkedIn](https://www.linkedin.com/in/shadyemad2) | [GitHub](https://github.com/shadyemad2)  

