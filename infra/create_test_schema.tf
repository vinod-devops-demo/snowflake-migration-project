resource "snowflake_schema" "test_schema" {
  name     = "TEST_SCHEMA_PIPELINE"
  database = var.database_name # should be DEMO_DB (matches your variables)
  comment  = "Created by pipeline test"
}