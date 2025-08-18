data "terraform_remote_state" "networking" {
  backend = "local"
  config = {
    path = "../terraform.tfstate"
  }
}

# Old hardcoded VPC ID: vpc-0d6f42537ad0034e7
resource "aws_security_group" "test_ec2_sg" {
  name        = "test-ec2-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = data.terraform_remote_state.networking.outputs.vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

variable "key_name" {
  description = "SSH key pair name for EC2"
  type        = string
}

module "test_ec2" {
  source        = "../modules/ec2"
  # subnet_id     = "subnet-0adb3f939a2b08189" # Old hardcoded subnet ID
  subnet_id     = data.terraform_remote_state.networking.outputs.public_subnet_ids[0]
  key_name      = var.key_name
  instance_type = "t2.micro"
  ami_id        = "ami-054400ced365b82a0"
  # security_group_ids = ["sg-xxxxxxxxxxxxxxxxx"] # Old hardcoded SG
  security_group_ids = [aws_security_group.test_ec2_sg.id]
}
