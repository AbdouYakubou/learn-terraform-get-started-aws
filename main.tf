# Configure the AWS provider and set the default region
provider "aws" {
  region = "us-west-2" # All resources will be created in AWS Oregon region
}

# Use the official AWS VPC module from the Terraform Registry
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"  # Module source from Terraform Registry
  version = "5.19.0"                          # Pin to a specific version to avoid breaking changes

  name = "example-vpc"    # Name tag for the VPC
  cidr = "10.0.0.0/16"   # IP range for the entire VPC (65,536 addresses)

  # Spread the VPC across 3 Availability Zones for high availability
  azs = ["us-west-2a", "us-west-2b", "us-west-2c"]

  # Private subnets — no direct internet access (used for databases, backend servers)
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]

  # Public subnets — has internet access (used for web servers, load balancers)
  public_subnets = ["10.0.101.0/24"]

  # Allow resources inside the VPC to get DNS hostnames (e.g. ec2.us-west-2.compute.internal)
  enable_dns_hostnames = true
}


# Fetch an existing AMI from AWS instead of hardcoding an ID
data "aws_ami" "ubuntu" {

  most_recent = true # If multiple AMIs match, pick the most recent one

  # Narrow down the AMI search using AWS filters
  filter {
    name = "name" # Filter by the AMI's name field

    # Match Ubuntu 24.04 Noble AMIs using a wildcard for the date suffix
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  # Only fetch AMIs from Canonical's official AWS account (trusted source)
  owners = ["099720109477"] # 099720109477 = Canonical (Ubuntu's publisher)
}

resource "aws_instance" "app_server" {
  # Use the latest Ubuntu AMI fetched from the data block
  ami = data.aws_ami.ubuntu.id

  # Use the instance type from variables.tf (default: t2.micro)
  instance_type = var.instance_type

  # Place the instance inside the VPC's default security group
  # (controls what traffic is allowed in and out)
  vpc_security_group_ids = [module.vpc.default_security_group_id]

  # Place the instance in the first private subnet of the VPC
  # [0] means the first item — "10.0.1.0/24"
  subnet_id = module.vpc.private_subnets[0]

  # Tag the instance with a name from variables.tf (default: "learn-terraform")
  tags = {
    Name = var.instance_name
  }
}