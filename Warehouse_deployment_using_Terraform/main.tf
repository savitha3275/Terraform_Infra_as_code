# main.tf — Provider configuration

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.87"
    }
  }

  # Optional: Remote state (recommended for real projects)
  backend "s3" {
    bucket = "streampulse-terraform-state"
    key    = "snowflake/terraform.tfstate"
    region = "eu-central-1"
  }
}

provider "snowflake" {
  account  = var.snowflake_account
  username = var.snowflake_user
  password = var.snowflake_password
  role     = "SYSADMIN"
}

