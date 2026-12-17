terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

#data block for subnets in the selected VPC
# data "aws_subnets" "selected_vpc" {
#   filter {
#     name   = "vpc-id"
#     values = ["vpc-04d3c257af2085948"]
#   }
# }

#### data block for subnets with tag Name = dev
data "aws_subnets" "selected_vpc_test" {
  filter {
    name   = "tag:Name"
    values = ["test"]
  }
}

data "aws_subnets" "selected_vpc" {
  filter {
    name   = "tag:Name"
    values = ["dev"]
  }
}


resource "aws_db_subnet_group" "day_7" {
  name       = "day-7-rds"
  subnet_ids = concat(data.aws_subnets.selected_vpc_test.ids, data.aws_subnets.selected_vpc.ids)
  description = "Subnets for day-7 RDS"
}


resource "aws_security_group" "day_7" {
  name        = "day-7-rds"
  description = "MySQL RDS with no inbound access"
  vpc_id      = "vpc-04d3c257af2085948"
}

resource "aws_db_instance" "day_7" {
  identifier                  = "day-7-rds"
  engine                      = "mysql"
  engine_version              = "8.4"
  instance_class              = "db.t4g.micro"
  allocated_storage           = 20
  storage_type                = "gp3"
  storage_encrypted           = true
  username                    = "dbadmin"
  password                    = "Cloud123"
  #manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.day_7.name
  vpc_security_group_ids      = [aws_security_group.day_7.id]
  publicly_accessible         = false
  multi_az                    = false
  backup_retention_period     = 1
  deletion_protection         = false
  skip_final_snapshot         = true
}

output "db_endpoint" {
  description = "MySQL endpoint, reachable only after inbound access is configured."
  value       = aws_db_instance.day_7.address
}

output "master_secret_arn" {
  description = "ARN of the RDS-managed Secrets Manager master credential."
  value       = aws_db_instance.day_7.master_user_secret[0].secret_arn
}