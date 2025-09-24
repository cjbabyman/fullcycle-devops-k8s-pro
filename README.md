# Fullcycle DevOps Kubernetes Project (Terraform + Kubernetes + Go)

This repository demonstrates a complete DevOps cycle extended to Kubernetes: provisioning an EKS cluster with Terraform, deploying a Go-based API on Kubernetes using manifests, and exposing the service through a LoadBalancer.

## Architecture

- **Terraform** provisions an Amazon EKS cluster (VPC, subnets, node group).
- **Kubernetes** manifests deploy a Go API as a Deployment, Service, and Ingress/LoadBalancer.
- **Go** provides a simple REST API with `/` and `/health` endpoints.

## Prerequisites

- AWS account and AWS CLI configured (`aws configure`)
- Terraform >= 1.6, kubectl >= 1.26, Go >= 1.21
- An SSH keypair for EC2 worker nodes if needed

## Quickstart

```bash
# Build Go API Docker image
cd go-service
docker build -t <your-dockerhub-username>/go-api:latest .
docker push <your-dockerhub-username>/go-api:latest
cd ..

# Provision EKS cluster
cd terraform
terraform init
terraform apply -auto-approve
aws eks --region $(terraform output -raw region) update-kubeconfig --name $(terraform output -raw cluster_name)
cd ..

# Deploy manifests
kubectl apply -f k8s/

# Test API
kubectl get svc go-api-service
# Grab the EXTERNAL-IP and curl it:
curl http://<EXTERNAL-IP>:8080/health
```

## Cleanup

```bash
cd terraform && terraform destroy -auto-approve
```

## Extensions

- Add an Ingress Controller + Let's Encrypt (cert-manager).
- Add observability with Prometheus and Grafana.
- Add CI/CD pipeline with GitHub Actions for Docker build + deploy.
