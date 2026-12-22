terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}
provider "aws" { region = "eu-central-1" }
module "eks_gitops" {
  source          = "../../modules/eks-gitops"
  cluster_name    = "gitops-platform-dev"
  environment     = "dev"
  vpc_cidr        = "10.10.0.0/16"
  azs             = ["eu-central-1a", "eu-central-1b"]
  private_subnets = ["10.10.1.0/24", "10.10.2.0/24"]
  public_subnets  = ["10.10.101.0/24", "10.10.102.0/24"]
  desired_nodes   = 1
  tags            = { Project = "multi-env-gitops-platform", Environment = "dev", ManagedBy = "terraform" }
}
