terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}
provider "aws" { region = "eu-central-1" }
module "eks_gitops" {
  source          = "../../modules/eks-gitops"
  cluster_name    = "gitops-platform-prod"
  environment     = "prod"
  vpc_cidr        = "10.30.0.0/16"
  azs             = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]
  private_subnets = ["10.30.1.0/24", "10.30.2.0/24", "10.30.3.0/24"]
  public_subnets  = ["10.30.101.0/24", "10.30.102.0/24", "10.30.103.0/24"]
  desired_nodes   = 3
  tags            = { Project = "multi-env-gitops-platform", Environment = "prod", ManagedBy = "terraform" }
}
