## 🧱 Core Infrastructure Components

| Component            | Description |
|----------------------|-------------|
| **AKS Cluster**       | Azure Kubernetes Service cluster with default node pool and optional workload pools |
| **Virtual Network**   | Dedicated VNET per environment to isolate traffic and control blast radius |
| **Subnets**           | AKS subnet delegated to Microsoft.ContainerService; optional firewall and NAT subnets |
| **Node Pools**        | Configurable node count and VM size per environment; supports scaling and isolation |
| **Remote State Backend** | Azure Storage Account per environment for Terraform state isolation |
| **Resource Groups**   | Logical grouping of AKS resources per environment for cost and access control |

---

## 🌐 Network Topology

Each environment uses a dedicated VNET with the following subnet structure:

- **AKS Subnet**: Delegated to AKS; hosts node pools and cluster resources  
- **Firewall Subnet** *(optional)*: Hosts Azure Firewall for outbound control  
- **NAT Gateway Subnet** *(optional)*: Enables SNAT for outbound traffic  
- **Hub Subnet** *(optional)*: For shared services like DNS, logging, or monitoring

All subnets are provisioned via Terraform and follow enterprise naming conventions.

---

## 🧩 Environment Isolation Strategy

| Environment | VNET | State Backend | Resource Group | Purpose |
|------------|------|----------------|----------------|---------|
| **Dev**    | `vnet-aks-dev` | `aks-workload-dev.tfstate` | `rg-aks-dev` | Feature development and experimentation |
| **Test**   | `vnet-aks-test` | `aks-workload-test.tfstate` | `rg-aks-test` | Integration testing and validation |
| **Prod**   | `vnet-aks-prod` | `aks-workload-prod.tfstate` | `rg-aks-prod` | Production workloads with hardened configuration |

Isolation is enforced at the network, state, and resource group levels.

---

## ⚙️ Node Pool Configuration

Each AKS cluster includes:

- **Default Node Pool**:  
  - VM Size: `Standard_DS2_v2`  
  - Node Count: 2 (configurable via `terraform.tfvars`)  
- **Workload Pools** *(future enhancement)*:  
  - Separate pools for system vs. application workloads  
  - Support for taints and affinity rules

Node pools are defined in `aks.tf` and parameterized via `variables.tf`.

---

## 📦 Terraform State Management

Each environment uses its own Azure Storage Account and container for remote state:

| Environment | Storage Account | Container | State Key |
|-------------|------------------|-----------|-----------|
| Dev         | `sttfstateaksdev01` | `tfstate` | `aks-workload-dev.tfstate` |
| Test        | `sttfstateakstest01` | `tfstate` | `aks-workload-test.tfstate` |
| Prod        | `sttfstateaksprod01` | `tfstate` | `aks-workload-prod.tfstate` |

This prevents state collisions and supports safe parallel development.

---

## 🔐 Security Boundaries

- No public IPs exposed  
- AKS subnet is private and delegated  
- `.gitignore` blocks secrets, state, and binaries  
- `terraform.tfvars` is never committed  
- Each environment is deployed independently

---

## 🛠️ Deployment Flow

1. **Dev**: Build and test features  
2. **Test**: Validate integration and scaling  
3. **Prod**: Apply hardened configuration after Test passes

All environments use the same Terraform structure for predictability and maintainability.

---

## 🏁 Summary

This architecture supports:

- Environment isolation  
- Secure AKS deployment  
- Scalable node pool configuration  
- Clean Terraform hygiene  
- Enterprise-grade infrastructure patterns
