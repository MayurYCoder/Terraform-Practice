########################################
# Provider Configuration
########################################
provider "aws" {
  region = "us-east-1"
}

########################################
# Security Group
########################################
resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = "vpc-026fc23ecc44c9e87"

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ec2-sg"
  }
}

########################################
# EC2 Instance
########################################
resource "aws_instance" "my_ec2" {
  ami                         = "ami-0360c520857e3138f"
  instance_type               = "t2.micro"
  
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  
  associate_public_ip_address = true

  tags = {
    Name = "Demo_EC2"
  }
}
