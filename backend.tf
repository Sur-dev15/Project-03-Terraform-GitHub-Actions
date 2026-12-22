
terraform {
  backend "s3" {
    bucket       = "project03-205558941690-tfstate"
    key          = "project03/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
