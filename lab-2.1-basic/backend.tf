terraform {
  backend "s3" {
    bucket         = "terraform-labs-state-d3c9f0f3"
    key            = "lab/dev/terraform.tfstate"
    region         = "ap-southeast-2"
    dynamodb_table = "terraform-locks-d3c9f0f3"
    encrypt        = true
  }
}
