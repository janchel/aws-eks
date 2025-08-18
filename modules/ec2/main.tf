variable "subnet_id" { type = string }
variable "key_name" { type = string }
variable "instance_type" { type = string }
variable "ami_id" { type = string }
variable "security_group_ids" { type = list(string) }

resource "aws_instance" "test" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name
  associate_public_ip_address = true
  vpc_security_group_ids = var.security_group_ids
  tags = {
    Name = "test-ec2-public"
  }
}

output "instance_id" {
  value = aws_instance.test.id
}
output "public_ip" {
  value = aws_instance.test.public_ip
}
