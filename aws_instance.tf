resource "aws_instance" "bia-dev" {
  ami           = "ami-02f3f602d23f1659d"
  instance_type = "t3.micro"
  tags = {
    ambiente = "dev"
    Name     = var.instance_name
  }
  subnet_id = local.subnet_zone_b
  associate_public_ip_address = true
  #ipv6_address_count = 1
  vpc_security_group_ids = [aws_security_group.bia_dev.id, aws_security_group.bia_ec2.id]
  root_block_device {
    volume_size = 10
  }
iam_instance_profile = aws_iam_instance_profile.role_acesso_ssm.name
user_data = "${file("userdata_biadev.sh")}"
key_name = "wordpress"  # TODO: migrar para aws_key_pair.bia_dev no próximo destroy/apply planejado
}

