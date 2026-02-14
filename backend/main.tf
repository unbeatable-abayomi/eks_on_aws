provider "aws" {
  region = "us-west-2"
}

resource "aws_s3_bucket" "example" {
  bucket = "yomi-demo-terraform-eks-state-s3-bucket"

  lifecycle {
    prevent_destroy = false
  }
}


resource "aws_dynamodb_table" "basic-dynamodb_table" {
  name         = "terraform-eks-state-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}