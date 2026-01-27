# Azure Enterprise AKS Dev Environment

This repository contains the Terraform configuration for deploying a secure, enterprise-grade Azure Kubernetes Service (AKS) cluster in the **Dev environment**. It is part of a modular, multi-environment infrastructure stack designed for scalability, security, and maintainability.

---

## 📦 Components

- **AKS Cluster**: Configured with node pools, RBAC, and network policies
- **Virtual Network & Subnets**: Isolated networking for AKS and supporting resources
- **Azure Firewall & NAT Gateway**: Optional integration for outbound control
- **Remote State Backend**: Uses Azure Storage for Terraform state management
- **Modular Design**: Clean separation of concerns across `.tf` files

---

## 📁 File Structure

| File              | Purpose                                      |
|------------------|----------------------------------------------|
| `main.tf`         | Orchestration entry point                    |
| `aks.tf`          | AKS cluster definition                       |
| `network.tf`      | Virtual network and subnet configuration     |
| `providers.tf`    | Azure provider setup                         |
| `backend_dev.tf`  | Remote state backend for Dev environment     |
| `variables.tf`    | Input variables                              |
| `outputs.tf`      | Output values                                |

---

## 🚫 Security Hygiene

This repo **does not contain**:

- `terraform.tfvars`  
- `.terraform/` provider binaries  
- `terraform.tfstate`  
- Any secrets, credentials, or environment-specific values

All sensitive data is managed locally and excluded via `.gitignore`.

---

## 🚀 Deployment

To deploy this configuration:

```bash
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

> Ensure your `terraform.tfvars` file is stored securely and never committed.

---

## 📌 Notes

- This is the **Dev environment only**.  
- Test and Prod configurations are maintained separately.  
- Designed for enterprise workloads with future integration into CI/CD pipelines.

---

## 📈 Future Enhancements

- Add role-based access control (RBAC) modules  
- Integrate Azure Monitor and Log Analytics  
- Expand node pool configuration for workload isolation  
- Harden network policies and firewall rules

---

## 🛡️ Author

**Joshua Phillis**  
Retired Army National Guard Major | Cloud & Platform Engineer  
GitHub: [@joshphillis](https://github.com/joshphillis)

```

---

Let me know if you want to tailor this for Test and Prod later, or add architecture diagrams and deployment guides. You’re building this exactly right.
