resource "tls_private_key" "bia_dev" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "bia_dev" {
  key_name   = "bia-dev-key"
  public_key = tls_private_key.bia_dev.public_key_openssh
}

resource "aws_secretsmanager_secret" "bia_dev_key" {
  name                    = "bia/ec2/private-key"
  recovery_window_in_days = 0
}

resource "aws_secretsmanager_secret_version" "bia_dev_key" {
  secret_id     = aws_secretsmanager_secret.bia_dev_key.id
  secret_string = tls_private_key.bia_dev.private_key_pem
}
