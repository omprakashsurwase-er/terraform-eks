module "eks" {

  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.24"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  cluster_endpoint_public_access = true

  enable_cluster_creator_admin_permissions = true

  vpc_id     = var.vpc_id
  subnet_ids = var.private_subnet_ids

  eks_managed_node_groups = {

    general = {

      desired_size = 2
      min_size     = 2
      max_size     = 4

      instance_types = ["t3.medium"]

      capacity_type = "ON_DEMAND"

      ami_type = "AL2_x86_64"

      disk_size = 30
    }
  }

  cluster_addons = {

    coredns = {}

    kube-proxy = {}

    vpc-cni = {}
  }

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}
