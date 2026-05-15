terraform {
  backend "s3" {
    bucket  = "terraform-state-eks-vpc-843121826181"
    key     = "root/terraform.tfstate"
    region  = "eu-central-1"
    profile = "terraform-admin"
  }
}