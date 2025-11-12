provider "aws" {
  region = var.region
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# EC2 Instance
resource "aws_instance" "mysql_instance" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = data.aws_subnets.default.ids[0]
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.mysql_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install docker python3 -y
              yum install -y git 
              systemctl start docker
              systemctl enable docker
              usermod -aG docker ec2-user
              docker run -d --name mysql -e MYSQL_ROOT_PASSWORD=chakri -p 3306:3306 mysql:latest

              EOF

  tags = {
    Name = "Terraform-MySQL"
  }
}



