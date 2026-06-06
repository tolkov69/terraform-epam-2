# Configure AWS Provider
provider "aws" {
  region = var.region
}

# Data source for existing VPC
data "aws_vpc" "cmtr-n4gamer9-vpc" {
  filter {
    name   = "tag:Name"
    values = ["cmtr-n4gamer9-vpc"]
  }
}

# Data source for public subnets
data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.cmtr-n4gamer9-vpc.id]
  }

  filter {
    name   = "tag:Name"
    values = ["*public*"]
  }
}

# Data source for specific subnet details (first public subnet)
data "aws_subnet" "selected" {
  id = data.aws_subnets.public.ids[0]
}

# Data source for existing security group
data "aws_security_group" "cmtr-n4gamer9-sg" {
  filter {
    name   = "group-name"
    values = ["cmtr-n4gamer9-sg"]
  }

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.cmtr-n4gamer9-vpc.id]
  }
}

# Get latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# EC2 Instance
resource "aws_instance" "cmtr-n4gamer9-ec2" {
  ami                         = data.aws_ami.amazon_linux_2.id
  instance_type               = "t2.micro"
  key_name                    = aws_key_pair.cmtr-n4gamer9-keypair.key_name
  subnet_id                   = data.aws_subnet.selected.id
  vpc_security_group_ids      = [data.aws_security_group.cmtr-n4gamer9-sg.id]
  associate_public_ip_address = true

  tags = {
    Name    = "cmtr-n4gamer9-ec2"
    Project = var.project_name
    ID      = var.project_id
  }
}