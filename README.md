# Azure Resource Group Provisioning with Terraform

This repository contains Terraform configurations for provisioning Azure infrastructure, specifically Azure Resource Groups across multiple environments using dynamic `for_each` resource creation and environment-based directory separation.

---

## 📁 Repository Structure

```text
.
├── environment/
│   ├── prepod/                # Pre-production environment configuration
│   │   ├── main.tf
│   │   ├── provider.tf        # Provider & azurerm remote backend configuration
│   │   ├── terraform.tfvars
│   │   └── variables.tf
│   └── prod/                  # Production environment configuration
│       ├── main.tf            # Dynamic azurerm_resource_group provisioner
│       ├── provider.tf        # HashiCorp AzureRM provider settings (v5.0.1)
│       ├── terraform.tfvars   # Production resource group parameters
│       └── variables.tf       # Input variable declarations
├── module/                    # Reusable module definitions
│   └── main.tf
├── .gitignore                 # Terraform ignore rules (state, .terraform dir, overrides)
└── README.md                  # Project documentation
```

---

## 🛠️ Prerequisites

Ensure the following tools are installed and configured on your machine before running Terraform:

- **[Terraform CLI](https://developer.hashicorp.com/terraform/downloads)** (v1.0+)
- **[Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli)**
- An active **Azure Subscription** with permissions to create Resource Groups.

---

## 🔐 Azure Authentication

Authenticate to your Azure account using the Azure CLI:

```bash
az login
```

If you have access to multiple subscriptions, set your active subscription:

```bash
az account set --subscription "<YOUR_SUBSCRIPTION_ID_OR_NAME>"
```

---

## 🚀 Quick Start & Deployment Guide

### Deploying Production (`prod`)

1. Navigate to the `prod` environment directory:
   ```bash
   cd environment/prod
   ```

2. Initialize Terraform (downloads the required AzureRM provider plugin v5.0.1):
   ```bash
   terraform init
   ```

3. Generate and review the execution plan:
   ```bash
   terraform plan
   ```

4. Apply the configuration to create the Azure Resource Groups:
   ```bash
   terraform apply
   ```

---

## 📄 Configuration Reference

### Variable Structure (`variables.tf`)

```hcl
variable "rgs" {
  description = "Map of resource group objects to be created"
}
```

### Environment Input Variables (`terraform.tfvars`)

The `prod` environment provisions multiple Resource Groups dynamically via map iteration:

```hcl
rgs = {
  rg1 = {
    name     = "rg1"
    location = "East US"
  }
  rg2 = {
    name     = "rg2"
    location = "West US"
  }
}
```

### Terraform Resource Creation (`main.tf`)

```hcl
resource "azurerm_resource_group" "rg" {
  for_each = var.rgs
  name     = each.value.name
  location = each.value.location
}
```

---

## 🧹 Resource Cleanup

To remove all provisioned resources for a specific environment:

```bash
cd environment/<env_name>
terraform destroy
```
