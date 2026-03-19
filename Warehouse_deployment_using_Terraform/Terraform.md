# Terraform init
# Terraform plan
# Terraform apply

1. main.tf

terraform {} → defines version + provider
snowflake provider → connects Terraform to Snowflake
role = SYSADMIN → required to create infra
backend "s3" → stores state remotely (important in teams)

2. variables.tf
Defines all configurable inputs
Uses map(object) → powerful for structured configs
sensitive = true → hides passwords

3. tfvars
4. tfvars dev
Smaller warehouses
Lower cost
Faster auto-suspend

5. locals.tf
setproduct() → creates all DB + schema combinations
Avoids manual duplication

6. warehouses.tf
for_each → creates multiple warehouses dynamically

Connects to monitor using key mapping

7. databases.tf
8. roles.tf
9. grants.tf
In real project, you'd expand:
Schema grants
Database grants
Read vs write permissions
10. monitors.tf
11. outputs.tf

HOW TO RUN
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"

For dev:

terraform apply -var-file="dev.tfvars"


ENVIRONMENT DIFFERENCE SUMMARY:
| Resource        | PROD     | DEV   |
| --------------- | -------- | ----- |
| Warehouse size  | M / L    | XS    |
| Auto suspend    | 300s     | 60s   |
| Time Travel     | 7 days   | 1 day |
| Monitor credits | 500–1000 | 100   |
| Cost            | High     | Low   |

QandA:
Terraform (by HashiCorp) is an Infrastructure as Code (IaC) tool that lets you define, create, and manage infrastructure using code instead of doing things manually.

Example: Instead of manually creating Snowflake warehouses or AWS resources, you write .tf files and run:

terraform apply
