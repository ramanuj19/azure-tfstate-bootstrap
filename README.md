# azure-tfstate-bootstrap

[![Terraform Check](https://github.com/ramanuj19/azure-tfstate-bootstrap/actions/workflows/terraform-check.yml/badge.svg)](https://github.com/ramanuj19/azure-tfstate-bootstrap/actions/workflows/terraform-check.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Automated **Azure remote state backend** bootstrap for Terraform projects.
Provisions a hardened Storage Account and private Blob container to safely store
`.tfstate` files across `dev`, `qa`, and `prod` environments.

## What It Creates

- **Resource Group:** Dedicated state backend RG with optional `CanNotDelete` management lock
- **Storage Account:** `TLS 1.2` enforced, public blob access disabled, blob versioning enabled, 14-day soft delete for blobs & containers
- **Blob Container:** Private `tfstate` container for state isolation (`<env>.tfstate`)

## Quick Start

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
# Update storage_account_name to a globally unique lowercase name

terraform init
terraform plan
terraform apply
```

## Using the Backend in Other Repos

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-backend"
    storage_account_name = "<your-storage-account-name>"
    container_name       = "tfstate"
    key                  = "dev.tfstate"
  }
}
```

## License

MIT — see [LICENSE](LICENSE).
