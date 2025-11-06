# MacroMate Auth Service

This module provisions Cognito authentication for MacroMate.
It references shared resources (IAM, CloudWatch) from the `core` layer via remote state.

## Deploy
terraform init
terraform plan
terraform apply -auto-approve