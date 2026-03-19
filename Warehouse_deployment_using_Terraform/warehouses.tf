resource "snowflake_warehouse" "this" {
  for_each = var.warehouse_configs

  name               = "${local.name_prefix}_${upper(each.key)}_WH"
  warehouse_size     = each.value.size
  auto_suspend       = each.value.auto_suspend
  auto_resume        = true
  min_cluster_count  = each.value.min_clusters
  max_cluster_count  = each.value.max_clusters
  scaling_policy     = each.value.scaling_policy

  resource_monitor = snowflake_resource_monitor.this[each.value.monitor].name

  comment = "Terraform managed warehouse"
}