resource "aws_secretsmanager_secret" "rds_password" {
  name                    = "bia/rds/password"
  recovery_window_in_days = 0
}

resource "aws_secretsmanager_secret_version" "rds_password" {
  secret_id     = aws_secretsmanager_secret.rds_password.id
  secret_string = jsonencode({
    username = "postgres"
    password = var.rds_password
  })
}
