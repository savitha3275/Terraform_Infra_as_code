variable "snowflake_account" {
  type        = string
  description = "Snowflake account"
}

variable "snowflake_user" {
  type        = string
}

variable "snowflake_password" {
  type        = string
  sensitive   = true
}

variable "environment" {
  type = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod"
  }
}

variable "warehouse_configs" {
  type = map(object({
    size            = string
    auto_suspend    = number
    min_clusters    = number
    max_clusters    = number
    scaling_policy  = string
    monitor         = string
  }))
}

variable "database_names" {
  type = list(string)
}

variable "schema_names" {
  type = list(string)
}

variable "role_names" {
  type = list(string)
}

variable "resource_monitors" {
  type = map(object({
    credit_quota = number
  }))
}

variable "time_travel_days" {
  type    = number
  default = 1
}