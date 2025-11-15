data "aws_ssm_parameter" "new_rds_db_username" {
  name  = "/production/new_rds_db_username/"
  type  = "String"
  value = "victor"
}
