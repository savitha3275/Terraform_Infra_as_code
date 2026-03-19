resource "snowflake_role" "this" {
  for_each = toset(var.role_names)

  name = "${local.name_prefix}_${each.key}"
}

resource "snowflake_role_grants" "hierarchy" {
  for_each = local.role_hierarchy

  role_name = each.key
  roles     = each.value
}