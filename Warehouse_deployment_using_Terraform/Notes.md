1. What is Terraform?

👉 Terraform is an Infrastructure as Code tool used to provision and manage cloud and data infrastructure using declarative configuration files.

2. Why did you use Terraform in your project?

👉 To automate Snowflake infrastructure setup, ensure consistency across environments, and enable reproducible deployments.

3. What is terraform plan vs apply?

plan → shows what will change

apply → actually creates/updates resources

4. What is a provider?

👉 A plugin that lets Terraform interact with services (e.g., Snowflake, AWS)

5. What are variables and locals?

Variables → external inputs (env, configs)

Locals → computed reusable values

6. What is for_each?

👉 Used to create multiple resources dynamically (like multiple warehouses)

7. How did you handle multiple environments?

👉 Used:

terraform.tfvars → production

dev.tfvars → development

Environment-based configs

8. What is Terraform state?

👉 A file that tracks real infrastructure so Terraform knows what exists

9. Why use remote state?

👉 To:

Share state across team

Avoid conflicts

Enable collaboration

10. What challenges did you face?

👉 Ans:

Managing role-based access (RBAC)

Handling dependencies between resources

Structuring configs for scalability