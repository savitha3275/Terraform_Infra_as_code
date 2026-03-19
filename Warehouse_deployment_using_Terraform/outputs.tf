output "warehouse_names" {
  value = { for k, v in snowflake_warehouse.this : k => v.name }
}

output "database_names" {
  value = keys(snowflake_database.this)
}

output "schema_names" {
  value = keys(snowflake_schema.this)
}

output "role_names" {
  value = keys(snowflake_role.this)
}

output "monitor_names" {
  value = keys(snowflake_resource_monitor.this)
}