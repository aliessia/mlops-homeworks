terraform {
  backend "s3" {
    bucket  = "mlops-tfstate-alesya"
    key     = "vpc/terraform.tfstate"
    region  = "eu-north-1"
    encrypt = true
    profile = "default"
  }
}
