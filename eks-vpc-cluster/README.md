# EKS VPC Cluster

Terraform project for deploying VPC and EKS cluster in AWS.

## Структура проєкту

```
eks-vpc-cluster/
├── main.tf          # Кореневий модуль
├── variables.tf
├── outputs.tf
├── terraform.tf
├── backend.tf
├── vpc/             # VPC модуль
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tf
│   └── backend.tf
├── eks/             # EKS модуль
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tf
│   └── backend.tf
└── README.md
```

## What is being created

- VPC with public and private subnets in 2 AZ
- NAT Gateway for private subnets
- EKS cluster version 1.31
- Two node groups (cpu-nodes, gpu-nodes) on t3.micro

## Prerequisites

- Terraform >= 1.0
- AWS CLI >= 2.0
- kubectl
- AWS profile `terraform-admin` with AdministratorAccess rights
- S3 bucket `terraform-state-eks-vpc-843121826181` for storing state

## Deployment

### 1. Create a VPC

```bash
cd vpc
terraform init
terraform apply
```

### 2. Create EKS

```bash
cd ../eks
terraform init
terraform apply
```

### 3. Connect to the cluster

```bash
aws eks --region eu-central-1 update-kubeconfig \
--name eks-cluster \
--profile terraform-admin

kubectl get nodes
```

## Infrastructure Removal

Remove in reverse order — first EKS, then VPC:

```bash
cd eks
terraform destroy

cd ../vpc
terraform destroy
```

Delete the S3 bucket for state manually if no longer needed.
