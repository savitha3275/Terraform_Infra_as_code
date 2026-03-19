# dev

environment = "dev"

time_travel_days = 1

warehouse_configs = {
  loading = {
    size = "XSMALL"
    auto_suspend = 60
    min_clusters = 1
    max_clusters = 1
    scaling_policy = "ECONOMY"
    monitor = "dev"
  }
}

resource_monitors = {
  dev = { credit_quota = 100 }
}