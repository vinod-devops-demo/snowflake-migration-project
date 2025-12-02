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

  user = var.snowflake_username
  password = var.snowflake_password
  role     = var.snowflake_role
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