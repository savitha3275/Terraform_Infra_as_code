resource "snowflake_database" "this" {
  for_each = toset(var.database_names)

  name                        = each.value
  data_retention_time_in_days = var.time_travel_days

  comment = "Terraform managed database"
}

resource "snowflake_schema" "this" {
  for_each = local.database_schemas

  name     = each.value.schema
  database = each.value.database

  depends_on = [snowflake_database.this]

  comment = "Terraform managed schema"
}