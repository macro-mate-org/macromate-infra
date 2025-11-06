variable "region" {
  default = "us-east-1"
}

variable "bucket_name" {
  default = "macromate-terraform-state"
}

variable "lock_table_name" {
  default = "macromate-terraform-locks"
}
