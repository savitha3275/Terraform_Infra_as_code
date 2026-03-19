environment = "prod"

snowflake_account  = "your_account"
snowflake_user     = "your_user"
snowflake_password = "your_password"

database_names = ["STREAMPULSE_PROD", "STREAMPULSE_STAGING"]

schema_names = ["RAW", "STAGING", "ANALYTICS", "MARTS"]

role_names = ["LOADER", "TRANSFORMER", "ANALYST", "REPORTER", "DEVELOPER", "DATA_ADMIN"]

time_travel_days = 7

warehouse_configs = {
  loading = {
    size = "MEDIUM"
    auto_suspend = 300
    min_clusters = 1
    max_clusters = 2
    scaling_policy = "STANDARD"
    monitor = "loading"
  }

  transform = {
    size = "LARGE"
    auto_suspend = 300
    min_clusters = 1
    max_clusters = 3
    scaling_policy = "STANDARD"
    monitor = "analytics"
  }
}

resource_monitors = {
  loading   = { credit_quota = 500 }
  analytics = { credit_quota = 1000 }
  dev       = { credit_quota = 200 }
}