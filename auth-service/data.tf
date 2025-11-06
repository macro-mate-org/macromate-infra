data "terraform_remote_state" "core" {
  backend = "s3"
  config = {
    bucket = "macromate-terraform-state"
    key    = "core/terraform.tfstate"
    region = "us-east-1"
  }
}
