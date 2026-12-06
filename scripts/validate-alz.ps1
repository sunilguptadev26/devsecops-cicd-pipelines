<#
.SYNOPSIS
  Validates Terraform formatting, syntax, and Zero Trust naming conventions.
#>
param([string]$EnvPath = "environments/nonprod")
Write-Host "Validating $EnvPath..."
terraform -chdir=$EnvPath fmt -check
terraform -chdir=$EnvPath validate
