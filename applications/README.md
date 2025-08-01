# Sample Applications

This directory contains sample applications that demonstrate different deployment patterns with ArgoCD.

[TOC]

## Directory Structure

```
applications/
├── README.md                    # This file
├── 1-simple-app/              # Basic Kubernetes manifests
│   ├── deployment.yaml
│   └── service.yaml
├── 2-helm-app/                # Helm chart application
│   ├── Chart.yaml
│   ├── values.yaml
│   └── templates/
└── 3-kustomize-app/           # Kustomize-based application
    ├── base/                  # Base configuration
    ├── overlays/
    │   ├── development/       # Dev-specific config
    │   └── production/        # Prod-specific config
```

## Learning Path

### Step 1: Simple App (`1-simple-app/`)

- **What**: Basic Kubernetes Deployment and Service
- **Learn**: How ArgoCD deploys plain YAML manifests
- **Deploy**: Apply the corresponding ArgoCD Application

### Step 2: Helm App (`2-helm-app/`)

- **What**: Helm chart with templating
- **Learn**: How ArgoCD handles Helm charts
- **Deploy**: Apply the Helm-based ArgoCD Application

### Step 3: Kustomize App (`3-kustomize-app/`)

- **What**: Environment-specific configurations
- **Learn**: How ArgoCD uses Kustomize overlays
- **Deploy**: Apply both development and production ArgoCD Applications

## How to Use

1. **Deploy ArgoCD** (see main [README.md](../README.md))
2. **Apply ArgoCD Applications** from `../argocd-config/applications/`
3. **Watch ArgoCD sync** the applications from this directory
4. **Modify files here** and see ArgoCD detect and sync changes

## Connection to ArgoCD

Each subdirectory here is referenced by ArgoCD Application manifests in:

- `../argocd-config/applications/`

The ArgoCD Applications point to these directories as their `source.path`.
