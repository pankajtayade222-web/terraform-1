terraform {
  backend "s3" {
    bucket = "qwertyxcvbn"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
