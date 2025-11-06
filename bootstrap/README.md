Here’s a clean, **concise** and **easy-to-follow README.md** for the new
`infra/bootstrap/` module — no emojis, no fluff, just clear steps.

---

# MacroMate – Bootstrap Infrastructure

This module creates the Terraform **remote state backend** used by all other infrastructure stacks.
It provisions an **S3 bucket** for Terraform state files and a **DynamoDB table** for state locking.

---

## Purpose

Terraform requires the backend bucket and lock table to exist before any other stack can initialize.
This module is run **once per AWS account / environment** to set them up.

---

## What It Creates

| Resource           | Description                              |
| ------------------ | ---------------------------------------- |
| **S3 Bucket**      | Stores Terraform state files (versioned) |
| **DynamoDB Table** | Handles Terraform state locking          |

---

## Files

| File               | Purpose                                             |
| ------------------ | --------------------------------------------------- |
| `main.tf`          | Defines the S3 bucket and DynamoDB table            |
| `variables.tf`     | Input variables for region, bucket, and table names |
| `terraform.tfvars` | Environment-specific values                         |
| `README.md`        | Documentation (this file)                           |

---

## Deploy Steps

1. Navigate to this folder:

   ```bash
   cd infra/bootstrap
   ```

2. Initialize Terraform:

   ```bash
   terraform init
   ```

3. Apply the configuration:

   ```bash
   terraform apply -auto-approve
   ```

4. Note the output values:

   * `bucket_name`
   * `lock_table_name`

These values are used in the backend block of other stacks such as `core/` and `auth-service/`.

---

## Example Backend Configuration for Other Modules

```hcl
terraform {
  backend "s3" {
    bucket         = "macromate-terraform-state"
    key            = "core/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "macromate-terraform-locks"
  }
}
```

---

## Cleanup (if ever needed)

To remove the backend resources:

```bash
terraform destroy -auto-approve
```

Only run this if you intend to delete all Terraform state for the account.

---

## Notes

* Run this module **only once** per AWS account or environment (e.g., dev, staging, prod).
* All other Terraform stacks (`core/`, `auth-service/`, etc.) will reuse this backend.
* Do not include these resources inside any other module.

---
