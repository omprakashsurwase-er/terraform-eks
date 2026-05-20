terraform {
  backend "s3" {
    bucket = "om-terraform-state-mumbai"
    key    = "eks/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
  }
}
