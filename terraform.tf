# Meta-block that defines the project requirements before any infrastructure is created
terraform {

  # Declare all external providers this project depends on
  required_providers {

    aws = {
      source  = "hashicorp/aws" # Official AWS provider from the Terraform Registry
      version = "~> 5.92"       # Use 5.92 or higher but less than 6.0
    }

  }

  required_version = ">=1.2" # Minimum Terraform CLI version required to run this config

}