Got it — here’s the **clean, emoji-free** and **easy-to-read** version of your
`infra/core/README.md`, including a simple **Mermaid diagram**.

---

# MacroMate – Core Infrastructure

This folder contains the shared AWS resources used by all MacroMate services such as Auth, User, and Analytics.

---

## What This Creates

* **S3 Bucket** – stores Lambda code and build artifacts
* **IAM Role** – shared execution role for Lambda functions
* **CloudWatch Log Group** – centralized logging for all services
* **API Gateway** – root endpoint shared by all APIs

---

## Architecture

![core architecture figure](image.png)

---

## Files

| File               | Purpose                                          |
| ------------------ | ------------------------------------------------ |
| `main.tf`          | Provider setup and S3 configuration              |
| `iam.tf`           | IAM role and policy definitions                  |
| `apigateway.tf`    | API Gateway root configuration                   |
| `cloudwatch.tf`    | Shared CloudWatch log group                      |
| `outputs.tf`       | Exposes shared resource values for other modules |
| `variables.tf`     | Common variables (project, region, environment)  |
| `terraform.tfvars` | Environment-specific settings                    |

---

## How to Deploy

```bash
cd infra/core
terraform init
terraform plan
terraform apply -auto-approve
```

After apply completes, note the output values:

* `artifact_bucket_name`
* `lambda_execution_role_arn`
* `api_gateway_endpoint`
* `cloudwatch_log_group_name`

---

## Using Core Outputs in Other Modules

Other Terraform modules (for example `auth-service/`) read the shared outputs with:

```hcl
data "terraform_remote_state" "core" {
  backend = "s3"
  config = {
    bucket = "macromate-terraform-state"
    key    = "core/terraform.tfstate"
    region = "us-east-1"
  }
}
```

Then reference them in code:

```hcl
role_arn = data.terraform_remote_state.core.outputs.lambda_execution_role_arn
```

---

## Cost

All resources remain within the AWS Free Tier
(S3, IAM, CloudWatch, and API Gateway).

---

## Next Step

Deploy the `infra/auth-service/` module.
It will automatically use the shared resources created in this core layer.
