# ArgoCD Configuration

This directory contains ArgoCD-specific configurations that tell ArgoCD **what** to deploy and **how** to manage it

[TOC]

## Directory Structure

```
argocd-config/
├── README.md                  # This file
├── applications/              # ArgoCD Application definitions
│   ├── 1-simple-app.yaml      # Points to applications/1-simple-app/
│   ├── 2-helm-app.yaml        # Points to applications/2-helm-app/
│   ├── 3a-kustomize-dev.yaml  # Points to applications/3-kustomize-app/overlays/development/
│   ├── 3b-kustomize-prod.yaml # Points to applications/3-kustomize-app/overlays/production/
│   └── app-of-apps.yaml       # Manages all the above applications
└── projects/                  # ArgoCD Project definitions (RBAC, policies)
    └── default-project.yaml
```

## Understanding ArgoCD Applications

### What is an ArgoCD Application?

An ArgoCD Application is a CRD (Custom Resource Definition) that tells ArgoCD:

- **WHERE** to find your app code (Git repo + path)
- **WHAT** cluster/namespace to deploy to
- **HOW** to sync (automatic vs manual)

### Application vs Application Code

- **This directory (`argocd-infra/`)**: ArgoCD Applications (the "pointers")
- **`../applications/` directory**: The actual application code being deployed

## Deployment Order

### Option 1: Deploy Individual Apps

```bash
# Deploy apps one by one to learn
kubectl apply -f applications/1-simple-app.yaml
kubectl apply -f applications/2-helm-app.yaml
kubectl apply -f applications/3a-kustomize-dev.yaml
```

### Option 2: App of Apps Pattern

```bash
# Deploy all apps at once using the App of Apps pattern
kubectl apply -f applications/app-of-apps.yaml
```

## How It Works

1. **Apply ArgoCD Application** from this directory
2. **ArgoCD reads** the `source.repoURL` and `source.path`
3. **ArgoCD fetches** the actual app manifests from `../applications/`
4. **ArgoCD deploys** the resources to the specified cluster/namespace
5. **ArgoCD monitors** for changes and keeps things in sync
