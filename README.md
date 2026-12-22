# Automated Multi-Env GitOps Platform

Declarative multi-environment GitOps platform using FastAPI, Helm, Argo CD ApplicationSet, Terraform (AWS EKS), and GitHub Actions CI.

## Runtime Proof & Promotion (Branch: chore/runtime-proof-devsecops)

- **Promotion Script:** Ran ./scripts/promote-env.ps1 -TargetEnv dev -ImageTag 1.0.1
- **Helm Template Diff (dev):** tag changed from 1.0.0 to 1.0.1
