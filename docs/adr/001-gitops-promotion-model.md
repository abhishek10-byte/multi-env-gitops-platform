# ADR 001: Multi-Environment GitOps Promotion Model

- **Status:** Accepted
- **Date:** 2026-12-22
- **Deciders:** Abhishek S

## Context
We need repeatable, auditable deployments across dev, staging, and prod using declarative Git state.

## Decision
- Single Helm chart (`helm/platform-api`) with overlays in `clusters/{dev,staging,prod}/values.yaml`.
- Argo CD `ApplicationSet` (`bootstrap/argocd/appset-platform-api.yaml`) manages all environments.
- Image tag promotions use `scripts/promote-env.ps1`.
