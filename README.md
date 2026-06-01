# Terraform Azure Project

This repository is structured to separate root configuration from reusable modules.

## Structure

- `main.tf` - root module calls for the environment
- `providers.tf` - provider and Terraform block configuration
- `variables.tf` - root-level variables
- `outputs.tf` - root-level outputs
- `backend.tf` - remote state backend configuration
- `modules/` - reusable Terraform modules
  - `resource_group/`
  - `storage_account/`
  - `storage_container/`

## Usage

1. Authenticate to Azure:
   ```bash
   az login
   ```
2. Initialize Terraform:
   ```bash
   terraform init
   ```
3. Plan:
   ```bash
   terraform plan
   ```
4. Apply:
   ```bash
   terraform apply
   ```
