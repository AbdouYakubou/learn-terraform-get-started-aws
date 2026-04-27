# 🏗️ Learn Terraform — AWS EC2 + VPC

A beginner Terraform project built by following the official [HashiCorp Terraform tutorial](https://developer.hashicorp.com/terraform/tutorials/aws-get-started). It provisions a complete AWS infrastructure including a VPC and an EC2 instance using Infrastructure as Code (IaC).

---

## 📐 Architecture

```
AWS (us-west-2)
└── VPC (10.0.0.0/16)
    ├── Public Subnet  (10.0.101.0/24) — us-west-2a
    ├── Private Subnet (10.0.1.0/24)  — us-west-2a
    ├── Private Subnet (10.0.2.0/24)  — us-west-2b
    ├── Internet Gateway
    ├── Route Tables
    ├── Security Groups
    └── EC2 Instance (Ubuntu 24.04 — t2.micro)
```

---

## 📁 Project Structure

```
learn-terraform-get-started-aws/
├── main.tf          # Core infrastructure (EC2 + VPC)
├── terraform.tf     # Provider & version requirements
├── variables.tf     # Input variables
├── outputs.tf       # Output values
└── README.md        # Project documentation
```

---

## ⚙️ Prerequisites

Before you begin, make sure you have:

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.2 installed
- [AWS CLI](https://aws.amazon.com/cli/) installed and configured
- An AWS account with an IAM user and access keys

---

## 🚀 Getting Started

**1. Clone the repository**
```bash
git clone https://github.com/your-username/learn-terraform-get-started-aws.git
cd learn-terraform-get-started-aws
```

**2. Configure AWS credentials**
```bash
aws configure
# Enter your Access Key ID, Secret Access Key, and region (us-west-2)
```

**3. Initialize Terraform**
```bash
terraform init
```

**4. Preview the infrastructure plan**
```bash
terraform plan
```

**5. Apply and create the infrastructure**
```bash
terraform apply
```

**6. Destroy the infrastructure when done**
```bash
terraform destroy
```

---

## 📦 Resources Created

| Resource | Description |
|---|---|
| `aws_vpc` | Virtual Private Cloud with CIDR `10.0.0.0/16` |
| `aws_subnet` (private x2) | Private subnets in `us-west-2a` and `us-west-2b` |
| `aws_subnet` (public x1) | Public subnet in `us-west-2a` |
| `aws_internet_gateway` | Allows public subnet to access the internet |
| `aws_route_table` | Routes traffic within the VPC |
| `aws_security_group` | Controls inbound and outbound traffic |
| `aws_instance` | Ubuntu 24.04 EC2 instance (`t2.micro`) |

---

## 🔧 Variables

| Variable | Description | Default |
|---|---|---|
| `instance_name` | Name tag for the EC2 instance | `learn-terraform` |
| `instance_type` | EC2 instance size | `t2.micro` |

You can override defaults at apply time:
```bash
terraform apply -var="instance_type=t3.micro"
```

---

## 📤 Outputs

| Output | Description |

| `instance_hostname` | Private DNS name of the EC2 instance |

View outputs anytime with:
```bash
terraform output
```

---

## ⚠️ Important Notes

- `t2.micro` is **AWS Free Tier eligible** — no charges if within free tier limits
- Always run `terraform destroy` when done to avoid unexpected charges
- Never commit `.tfstate` files or `.tfvars` files to GitHub

---

## 📚 Resources

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [AWS Provider Registry](https://registry.terraform.io/providers/hashicorp/aws/latest)
- [AWS VPC Module](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws/latest)
- [HashiCorp Learn](https://developer.hashicorp.com/terraform/tutorials)

---

## 👤 Author

**Abdullahi Yakubu**  
Built while learning Terraform through the official HashiCorp tutorial series.
