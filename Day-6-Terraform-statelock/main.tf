
resource "aws_vpc" "name" {
cidr_block = "10.0.0.0/16"
tags = {
    Name = "test"
}
}


resource "aws_subnet" "name" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.0.0/25"
}
resource "aws_s3_bucket" "name" {
  bucket = "veer-nit-testing"
}

resource "aws_sns_topic" "name" {
  name = "test-topic"
}

resource "aws_subnet" "name-2" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.1.0/25"
}

resource "aws_instance" "name-3" {
    ami           = "ami-0c55b159cbfafe1f0" # Replace with a valid AMI ID for your region
    instance_type = "t2.micro"
    subnet_id     = aws_subnet.name-2.id
}