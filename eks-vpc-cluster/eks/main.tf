data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket  = "terraform-state-eks-vpc-843121826181"
    key     = "vpc/terraform.tfstate"
    region  = "eu-central-1"
    profile = "terraform-admin"
  }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  cluster_endpoint_public_access = true

  vpc_id     = data.terraform_remote_state.vpc.outputs.vpc_id
  subnet_ids = data.terraform_remote_state.vpc.outputs.private_subnets

  eks_managed_node_groups = {
    cpu_nodes = {
      instance_types = ["t3.micro"]
      min_size       = 1
      max_size       = 2
      desired_size   = 1

      labels = {
        workload = "cpu"
      }
    }

    gpu_nodes = {
      instance_types = ["t3.micro"]
      min_size       = 1
      max_size       = 2
      desired_size   = 1

      labels = {
        workload = "gpu"
      }
    }
  }

  enable_cluster_creator_admin_permissions = true

  tags = {
    Environment = "learning"
    Project     = "eks-vpc-cluster"
  }
}