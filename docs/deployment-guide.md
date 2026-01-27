## 🧭 **1. Prerequisites**

### **Tools Required**
- Azure CLI installed and authenticated  
- Terraform installed (latest stable version)  
- Access to the Azure subscription hosting the AKS environments  
- Local `terraform.tfvars` file for each environment (never committed)

### **Azure Login**
```bash
az login
az account set --subscription "<your-subscription-id>"
```

---

## 🗂️ **2. Repository Structure**

Each environment has its own GitHub repository containing **8 files**:

| File | Purpose |
|------|---------|
| `main.tf` | Root orchestration |
| `aks.tf` | AKS cluster configuration |
| `network.tf` | VNET + subnet configuration |
| `providers.tf` | AzureRM provider setup |
| `backend_<env>.tf` | Remote state backend |
| `variables.tf` | Input variables |
| `outputs.tf` | Output values |
| `.gitignore` | Ensures secrets/state are never committed |

Environment‑specific values live **only** in your local `terraform.tfvars`.

---

## 🧩 **3. Backend Configuration**

Each environment uses its own Azure Storage backend:

### **Dev**
```
key = "aks-workload-dev.tfstate"
```

### **Test**
```
key = "aks-workload-test.tfstate"
```

### **Prod**
```
key = "aks-workload-prod.tfstate"
```

This ensures complete isolation and prevents state collisions.

---

## 🔐 **4. Local `terraform.tfvars` (Not Committed)**

Each environment requires its own `terraform.tfvars` file containing:

- Resource group names  
- AKS cluster name  
- DNS prefix  
- Node pool configuration  
- Subnet IDs  
- Tags  
- Any environment‑specific values  

Example (generic):
```hcl
aks_name        = "aks-dev-01"
dns_prefix      = "devaks"
node_count      = 2
node_vm_size    = "Standard_DS2_v2"
subnet_id       = "/subscriptions/.../subnets/aks-subnet"
resource_group  = "rg-aks-dev"
```

---

## 🚀 **5. Deployment Steps (Same for Dev, Test, Prod)**

Navigate into the environment folder (or clone the repo):

```bash
cd azure-enterprise-aks-dev
```

### **Step 1 — Initialize Terraform**
```bash
terraform init
```
This downloads providers and connects to the remote backend.

### **Step 2 — Validate Configuration**
```bash
terraform validate
```

### **Step 3 — Review the Plan**
```bash
terraform plan -var-file="terraform.tfvars"
```

### **Step 4 — Apply the Deployment**
```bash
terraform apply -var-file="terraform.tfvars"
```

Approve the plan when prompted.

---

## 🔄 **6. Updating an Environment**

When making changes:

1. Modify `.tf` files  
2. Run:
   ```bash
   terraform plan -var-file="terraform.tfvars"
   ```
3. Apply changes:
   ```bash
   terraform apply -var-file="terraform.tfvars"
   ```

Changes should flow **Dev → Test → Prod**.

---

## 🧹 **7. Clean Repo Hygiene**

Each repo intentionally excludes:

- `terraform.tfvars`  
- `.terraform/`  
- `terraform.tfstate`  
- Provider binaries  
- Crash logs  

This ensures no secrets or sensitive metadata ever reach GitHub.

---

## 📊 **8. Verification After Deployment**

After `terraform apply`, verify:

### **AKS Cluster**
```bash
az aks show -g <resource-group> -n <aks-name>
```

### **Node Pools**
```bash
az aks nodepool list -g <resource-group> --cluster-name <aks-name>
```

### **Credentials**
```bash
az aks get-credentials -g <resource-group> -n <aks-name>"
kubectl get nodes
```

---

## 🛡️ **9. Environment Promotion Workflow**

A recommended enterprise workflow:

1. **Dev** – Build, test, iterate  
2. **Test** – Validate integration, scaling, and policies  
3. **Prod** – Apply only after Test is stable  

This prevents drift and ensures predictable deployments.

---

## 🏁 **10. Summary**

You now have:

- A fully isolated Dev/Test/Prod AKS Terraform architecture  
- Clean, secure repos with zero secrets  
- A professional deployment guide suitable for recruiters, hiring managers, and real‑world teams
