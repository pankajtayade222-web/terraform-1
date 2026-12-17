
resource "aws_instance" "my_instance" {
  ami           = "ami-00be561c77abfcb70"
  instance_type = "t2.medium"
  tags = {
    Name= "test"
  }

}

#### Creation of SG #######
resource "aws_security_group" "sg" {
  name        = "custom-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = "vpc-0d0ced1ceae8ec58a"

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    #ipv4_cidr_blocks = ["192.168.0.0/16"]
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
    protocol    = "-1" #any protocol
    cidr_blocks = ["0.0.0.0/0"]
  }
}






