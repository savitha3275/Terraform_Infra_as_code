StreamPulse needs their entire Snowflake infrastructure defined as Terraform code. Currently, everything was created manually. 
write the Terraform configuration that can recreate it all with a single terraform apply.

Target infrastructure:

Category	        Resources
Databases	        STREAMPULSE_PROD, STREAMPULSE_STAGING
Schemas (per DB)	RAW, STAGING, ANALYTICS, MARTS
Warehouses	      LOADING_WH (M), TRANSFORM_WH (L), ANALYTICS_WH (L), REPORTING_WH (S), DEV_WH (XS)
Roles	            LOADER, TRANSFORMER, ANALYST, REPORTER, DEVELOPER, DATA_ADMIN
Resource Monitors	loading_monitor (500), analytics_monitor (1000), dev_monitor (200)
Role Hierarchy	  DATA_ADMIN → TRANSFORMER → LOADER, DATA_ADMIN → ANALYST → REPORTER
