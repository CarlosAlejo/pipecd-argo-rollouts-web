
# PipeCD + Argo Rollouts Web

Laboratorio DevOps para practicar GitOps y Canary Deployments.

## Stack

- Kubernetes / Floci EKS
- PipeCD
- Argo Rollouts
- Docker
- NGINX
- GitHub Actions
- GitHub Container Registry

## Arquitectura

GitHub -> PipeCD -> Kubernetes -> Argo Rollouts -> NGINX

## Aplicación

Namespace: demo-apps

Rollout: devops-web

Stable Service: devops-web-stable

Canary Service: devops-web-canary

## Publicar una imagen

```bash
git tag v1.0.0
git push origin v1.0.0
```

GitHub Actions publicará:

```text
ghcr.io/carlosalejo/pipecd-argo-rollouts-web:v1.0.0
```

## Observar el Rollout

```bash
kubectl argo rollouts get rollout devops-web -n demo-apps
```

## Ver la página web

```bash
kubectl port-forward -n demo-apps svc/devops-web-stable 8080:80
```

Abrir http://localhost:8080
