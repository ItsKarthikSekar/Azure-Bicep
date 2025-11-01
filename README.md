# Azure Multi-Environment Infrastructure with Bicep

[![Azure](https://img.shields.io/badge/Azure-Infrastructure-0078D4?style=flat&logo=microsoft-azure)](https://azure.microsoft.com/)
[![Bicep](https://img.shields.io/badge/Language-Bicep-0078D4?style=flat&logo=microsoft-azure)](https://docs.microsoft.com/en-us/azure/azure-resource-manager/bicep/)

This repository provides **Infrastructure as Code (IaC)** implementation using Azure Bicep for multi-environment deployments. It includes modular templates for networking, compute, and connectivity components.

## 🚀 Features

- Multi-environment support (Test and Acceptance)
- Modular and reusable Bicep templates
- Standardized networking and compute configurations
- Parameter-driven deployments

## 📋 Prerequisites

- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli) (Latest version)
- [Bicep CLI](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/install) (Latest version)
- Active Azure subscription
- Authenticated Azure CLI session (`az login`)

## 📁 Repository Structure

```
infra/
├── environments/                  # Environment configurations
│   ├── acc/                       # Acceptance environment
│   │   ├── main.bicep
│   │   └── params.json
│   └── test/                      # Test environment
│       ├── main.bicep
│       └── params.json
├── modules/                      # Reusable Bicep modules
│   ├── aci.bicep                 # Azure Container Instance
│   ├── nic.bicep                 # Network Interface
│   ├── nsg.bicep                 # Network Security Group
│   ├── public-ip.bicep           # Public IP
│   ├── vm-linux.bicep            # Linux VM
│   └── vnet.bicep                # Virtual Network
└── README.md
```

## 🚀 Deployment Instructions

### Test Environment

```bash
# Create resource group
az group create --name <RESOURCE-GROUP-NAME> --location <LOCATION>

# Deploy infrastructure
az deployment group create \
  --resource-group <RESOURCE-GROUP-NAME> \
  --template-file ./environments/test/main.bicep \
  --parameters @./environments/test/params.json
```

### Acceptance Environment

```bash
az deployment group create \
  --resource-group <RESOURCE-GROUP-NAME> \
  --template-file ./environments/acc/main.bicep \
  --parameters @./environments/acc/params.json
```

## 📝 Parameters

Each environment deployment requires specific parameters defined in the respective `params.json` files:
- `./environments/test/params.json` for Test environment
- `./environments/acc/params.json` for Acceptance environment
