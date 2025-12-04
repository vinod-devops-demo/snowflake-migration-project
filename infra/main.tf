terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = ">= 0.91.0"
    }
  }
}

provider "snowflake" {
  organization_name = "TRIUNIA"
  account_name      = "ZUB37027"
  account_name       = var.snowflake_account
  user               = var.snowflake_user
  password           = var.snowflake_password
  role               = var.snowflake_role
}

# Example: Create a database
resource "snowflake_database" "demo_db" {
  name = "DEMO_DB"
}

# Example: Create a schema
resource "snowflake_schema" "demo_schema" {
  name     = "PUBLIC"
  database = snowflake_database.demo_db.name
}