variable "instance_name" {
  type        = string
  description = "Nome da instance ec2 de trabalho"
  default     = "bia-dev-tf"
}

variable "rds_password" {
  type        = string
  description = "Senha do banco de dados RDS"
  sensitive   = true
}