terraform {
  backend "s3" {
    bucket = "veer-nit-deve"
    key    = "terraform.tfstate"
    encrypt        = true
    #use_lockfile     = true #s3 native locking supported  tf version 1.0.0 and above
    dynamodb_table = "terraform-state-locks" # any version of terraform supports this
    region = "us-east-1"
  }
}
