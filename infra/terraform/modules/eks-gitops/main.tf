module "vpc" {
  source               = "terraform-aws-modules/vpc/aws"
  version              = "6.9.0"
  name                 = "${var.cluster_name}-vpc"
  cidr                 = var.vpc_cidr
  azs                  = var.azs
  private_subnets      = var.private_subnets
  public_subnets       = var.public_subnets
  enable_nat_gateway   = true
  single_nat_gateway   = var.environment != "prod"
  enable_dns_hostnames = true
  tags                 = var.tags
}

module "eks" {
  source                         = "terraform-aws-modules/eks/aws"
  version                        = "21.30.2"
  cluster_name                   = var.cluster_name
  cluster_version                = var.cluster_version
  vpc_id                         = module.vpc.vpc_id
  subnet_ids                     = module.vpc.private_subnets
  cluster_endpoint_public_access = true
  eks_managed_node_groups = {
    gitops_workers = {
      instance_types = ["t3.medium"]
      min_size       = 1
      max_size       = 4
      desired_size   = var.desired_nodes
    }
  }
  tags = var.tags
}
