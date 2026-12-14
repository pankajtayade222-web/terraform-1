### careation of vpc ###
resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "dev"
  }
}

### creation of subnets (public/private) ###
resource "aws_subnet" "dev-1" {
  cidr_block        = "10.0.0.0/24"
  vpc_id            = aws_vpc.dev.id
  availability_zone = "us-east-1a"
  tags = {  
    Name = "dev-subnet-1"
  }
}
resource "aws_subnet" "dev-2" {
  cidr_block        = "10.0.1.0/24"
  vpc_id            = aws_vpc.dev.id
  availability_zone = "us-east-1a"
  tags = {
    Name = "dev-subnet-2"
  }
}

### creation of internet gateway ###
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id
}

### creation of route table ###
resource "aws_route_table" "dev" {
  vpc_id = aws_vpc.dev.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev.id
  }
}

### creation of route table association ###
resource "aws_route_table_association" "dev" {
  route_table_id = aws_route_table.dev.id
  subnet_id      = aws_subnet.dev-1.id
}

### creation of elastic ip ###
resource "aws_eip" "nat" {
  domain = "vpc"

}

### creation of nat gateway ###
resource "aws_nat_gateway" "dev" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.dev-1.id

}

### creation of private route table ###
resource "aws_route_table" "pvt" {
  vpc_id = aws_vpc.dev.id

### edit routes ###  
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.dev.id

  }

}

### creation of subnet association ###
resource "aws_route_table_association" "pvt" {
  route_table_id = aws_route_table.pvt.id
  subnet_id      = aws_subnet.dev-2.id

}

# if there are two private route table 
# resource "aws_route_table_association" "pvt-2" {
#   route_table_id = aws_route_table.pvt.id
#   subnet_id = aws_subnet.dev-2.id 
# }  


### creation of security group ###
resource "aws_security_group" "sg" {
  name        = "custome-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.dev.id

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    # ipv4 cidr block ["192.168.0.0/16"]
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
    protocol    = "-1" # any protocol 
    cidr_blocks = ["0.0.0.0/0"]

  }

}

### creation of server ###
resource "aws_instance" "dev" {
  ami                    = "ami-077b05da33b42e8ba"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.dev-1.id
  vpc_security_group_ids = [aws_security_group.sg.id]

}

