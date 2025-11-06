terraform {
  backend "s3" {
    bucket = "macromate-terraform-state"
    key    = "core/terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "macromate-terraform-locks"
  }
}

provider "aws" {
  region = var.region
}

resource "aws_s3_bucket" "artifact_bucket" {
  bucket        = "${var.project}-artifacts-${var.env}"
  force_destroy = true
}
