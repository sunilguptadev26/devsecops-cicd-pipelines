# DevSecOps CI/CD Pipelines — Trunk-Based IaC Automation

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?style=for-the-badge&logo=githubactions)](https://github.com/features/actions)
[![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-Pipelines-0078D7?style=for-the-badge&logo=azuredevops)](https://azure.microsoft.com/services/devops/)
[![DevSecOps](https://img.shields.io/badge/DevSecOps-Shift_Left-00C853?style=for-the-badge)](https://learn.microsoft.com/azure/devops/)

Reusable multi-stage **DevSecOps CI/CD YAML pipeline templates** implementing **Trunk-Based SCM Strategy** with automated `validate`, `security-scan`, `cost-estimation`, `apply`, and `drift-detection` stages.

## Pipeline Architecture

```mermaid
flowchart LR
    Code["Trunk Branch (main)"] --> Validate["1. Validate (fmt & validate)"]
    Validate --> SecScan["2. Security Scan (Checkov / tfsec)"]
    SecScan --> Cost["3. Cost Estimation (Infracost)"]
    Cost --> Apply["4. Apply (NonProd -> Prod)"]
    Apply --> Drift["5. Scheduled Drift Detection"]
```

## Repository Structure

```text
devsecops-cicd-pipelines/
├── .github/workflows/
│   └── terraform-devsecops.yml
├── scripts/
│   └── validate-alz.ps1
├── templates/
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```powershell
./scripts/validate-alz.ps1 -EnvPath "environments/nonprod"
```
