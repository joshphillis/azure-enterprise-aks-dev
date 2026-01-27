## 🔒 Backend Lock Error

**Error Message:**
```
Error acquiring the state lock: Error message from the storage provider: state blob is already locked
```

**Cause:**
Another `terraform plan` or `apply` is running, or a previous session didn’t release the lock.

**Fix:**
```bash
terraform force-unlock <LOCK_ID>
```

> Use only when you're sure no other session is active.

---

## 🧩 Subnet ID Mismatch

**Error Message:**
```
Subnet ID is not valid or not delegated to Microsoft.ContainerService
```

**Cause:**
- Subnet not delegated to AKS  
- Incorrect subnet ID in `terraform.tfvars`  
- Subnet doesn’t exist in the specified VNET

**Fix:**
1. Confirm subnet exists:
   ```bash
   az network vnet subnet show --name <subnet-name> --vnet-name <vnet-name> --resource-group <rg>
   ```
2. Confirm delegation:
   ```bash
   az network vnet subnet update \
     --name <subnet-name> \
     --vnet-name <vnet-name> \
     --resource-group <rg> \
     --delegations Microsoft.ContainerService/managedClusters
   ```
3. Update `terraform.tfvars` with correct subnet ID.

---

## 🔄 Provider Version Drift

**Error Message:**
```
Error: Incompatible provider version
```

**Cause:**
Different environments using mismatched provider versions.

**Fix:**
1. Pin provider version in `providers.tf`:
   ```hcl
   terraform {
     required_providers {
       azurerm = {
         source  = "hashicorp/azurerm"
         version = "~> 3.50.0"
       }
     }
   }
   ```
2. Run:
   ```bash
   terraform init -upgrade
   ```

---

## 📦 Missing Backend Block

**Error Message:**
```
No backend configuration found
```

**Cause:**
Missing or misnamed `backend_<env>.tf` file.

**Fix:**
- Ensure `backend_dev.tf`, `backend_test.tf`, or `backend_prod.tf` exists  
- Confirm it contains a valid `terraform { backend "azurerm" {} }` block  
- Only one backend block per folder

---

## 🚫 State File Already Exists

**Error Message:**
```
Error: Remote state already exists
```

**Cause:**
Terraform is trying to reinitialize an existing backend.

**Fix:**
- Do not delete or overwrite existing state unless intentional  
- Use `terraform init` without `-reconfigure` unless migrating

---

## 🔐 Authentication Errors

**Error Message:**
```
Error: AuthorizationFailed or InvalidClientSecret
```

**Cause:**
Azure CLI not logged in, expired token, or missing permissions.

**Fix:**
```bash
az login
az account set --subscription "<your-subscription-id>"
```

Ensure your identity has Contributor access to the resource group.

---

## 🧼 Local Cache Conflicts

**Symptoms:**
- Terraform behaves inconsistently  
- Unexpected errors during `plan` or `apply`

**Fix:**
```bash
rm -rf .terraform/
rm .terraform.lock.hcl
terraform init
```

This resets the local cache and lock file.

---

## 🛑 AKS Deployment Fails Without Error

**Symptoms:**
- `terraform apply` completes but AKS cluster is missing  
- No clear error message

**Cause:**
- Incorrect `terraform.tfvars` values  
- Subnet or resource group mismatch  
- Silent failure due to misconfigured inputs

**Fix:**
- Double-check `terraform.tfvars`  
- Validate subnet and resource group exist  
- Run `terraform plan` and inspect resource changes

---

## 🏁 Summary

This guide helps you:

- Resolve common Terraform errors  
- Maintain clean state and provider hygiene  
- Ensure AKS deployments succeed across Dev/Test/Prod  
- Operate like a real platform engineer
