# aws-eks
<<<<<<< HEAD

## Overview

This repository provides a modular Terraform setup for deploying AWS EKS clusters, supporting multiple environments (staging, qa, etc.) and seamless networking. The workflow ensures networking is validated before EKS deployment, minimizing drift and deployment errors.

## Deployment Workflow

### 1. Networking Setup

- **Edit and apply** the root `main.tf` to create the VPC, public/private subnets, and internet gateway.
- **Outputs** for VPC and subnet IDs are defined in the root `outputs.tf`.
- Run:
  ```bash
  terraform init
  terraform apply
  ```

### 2. Test Networking

- Go to the `test` folder.
- Deploy a test EC2 instance in a public subnet using the outputs from the root state file.
- The EC2 instance uses a security group that allows SSH (port 22) and HTTP (port 80).
- Sensitive values (like your EC2 key pair name) should be set via variables and stored in `terraform.tfvars`, not hardcoded in `.tf` files.
- Run:
  ```bash
  terraform init
  terraform apply
  ```
- **SSH** into the EC2 instance to verify networking works.

### 3. Secure Information & .gitignore

- Always use variables and `terraform.tfvars` for sensitive information (e.g., key pair names, secrets).
- Your `.gitignore` should include `*.tfvars` and specific tfvars files in all environments to prevent accidental exposure of secrets:
  ```
  *.tfvars
  test/terraform.tfvars
  environments/staging/terraform.tfvars
  environments/qa/terraform.tfvars
  ```
- Never hardcode secrets, passwords, or private ARNs in files tracked by git.

### 4. Environment Setup (staging, qa, etc.)

- Each environment (`environments/staging`, `environments/qa`) references the root networking outputs using `terraform_remote_state`.
- You do **not** need to manually create IAM roles for EKS; Terraform modules will handle this.
- When ready, add the EKS module block to your environment's `main.tf` and provide the required IAM role ARNs (created by Terraform).

common kubectl commands

# Configure kubectl to connect to your EKS cluster
aws eks update-kubeconfig --region ap-northeast-1 --name staging-eks

# View cluster nodes
kubectl get nodes

# View all pods in all namespaces
kubectl get pods --all-namespaces

# View all services in the default namespace
kubectl get svc

# Apply a deployment or service manifest
kubectl apply -f nginx-deployment.yaml
kubectl apply -f nginx-service.yaml

# Check the status of your NGINX deployment
kubectl get deployment nginx-hello

# Check the status of your NGINX service and get the external IP
kubectl get svc nginx-hello-svc

# View logs for a pod
kubectl logs <pod-name>

# Describe a pod or service for troubleshooting
kubectl describe pod <pod-name>
kubectl describe svc nginx-hello-svc

# Delete a deployment or service
kubectl delete -f nginx-deployment.yaml
kubectl delete -f nginx-service.yaml

---
=======
>>>>>>> 195954efafe53fab5142e2f9bbea10d4b8f04439
