# VPC: "10.10.0.0./16"
# Public Subnets:   ["10.10.1.0./24", "10.10.2.0/24"]
# Private Subnets:  ["10.10.11.0./24", "10.10.12.0/24"]
# Database Subnets: ["10.10.21.0./24", "10.10.22.0/24"]
# ALB Subnets:      ["10.10.31.0./24", "10.10.32.0/24"]
# TGW Subnets:      ["10.10.41.0./24", "10.10.42.0/24"]

module "public_vpc" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/vpc"       # Give the path to VPC MODULE accordingly

  vpc_name = "roboshop_public_vpc"

  # All the counts should be same 
  azs_count           = 2
  public_subnet_count = 2
  # tgw_subnet_count  = 2

  # No Private and Database Subnets
  private_subnet_count  = 0
  database_subnet_count = 0

  vpc_cidr             = "10.10.0.0/16"
  public_subnet_cidr   = ["10.10.1.0/24", "10.10.2.0/24"]
  
  # tgw_subnet_cidr    = ["10.10.41.0/28", "10.10.42.0/28"]

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  # EKS-VPC only (skip for normal VPC)
  # eks_cluster_name            = local.eks_cluster_name
  # eks_vpc_public_subnet_tags  = local.eks_vpc_public_subnet_tags       # For ELB (external) purpose
  # eks_vpc_private_subnet_tags = local.eks_vpc_private_subnet_tags      # For ELB (internal) purpose
}

module "private_vpc" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/vpc"       # Give the path to VPC MODULE accordingly

  vpc_name = "roboshop_eks_vpc"

  # All the counts should be same 
  azs_count            = 2
  private_subnet_count = 2
  alb_subnet_count     = 2
  # tgw_subnet_count   = 2

  # No Public and Database Subnets
  public_subnet_count   = 0
  database_subnet_count = 0

  vpc_cidr             = "10.20.0.0/16"
  private_subnet_cidr  = ["10.20.11.0/24", "10.20.12.0/24"]
  alb_subnet_cidr      = ["10.20.31.0/24", "10.20.32.0/24"]
  # tgw_subnet_cidr    = ["10.20.41.0/28", "10.20.42.0/28"]

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  # EKS-VPC only (skip for normal VPC)
   eks_cluster_name            = local.eks_cluster_name
   eks_vpc_private_subnet_tags = local.eks_vpc_private_subnet_tags      # For ELB (internal) purpose

  # eks_vpc_public_subnet_tags = local.eks_vpc_public_subnet_tags       # For ELB (external) purpose 
}

module "database_vpc" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/vpc"       # Give the path to VPC MODULE accordingly

  vpc_name = "roboshop_database_vpc"

  # All the counts should be same 
  azs_count             = 2
  database_subnet_count = 2
  # tgw_subnet_count    = 2

  # No Private and Database Subnets
  public_subnet_count   = 0
  private_subnet_count  = 0
  
  vpc_cidr             = "10.30.0.0/16"
  database_subnet_cidr = ["10.30.21.0/24", "10.30.22.0/24"]
  # tgw_subnet_cidr    = ["10.30.41.0/28", "10.30.42.0/28"]

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  # EKS-VPC only (skip for normal VPC)
  # eks_cluster_name            = local.eks_cluster_name
  # eks_vpc_public_subnet_tags  = local.eks_vpc_public_subnet_tags       # For ELB (external) purpose
  # eks_vpc_private_subnet_tags = local.eks_vpc_private_subnet_tags      # For ELB (internal) purpose
}

# =========================================================================
# Internet Gateway required for CloudFront VPC Origin.
# This does NOT make the private subnets public.
# =========================================================================

resource "aws_internet_gateway" "eks_private_vpc_igw" {
  vpc_id = module.eks_private_vpc.vpc_id

  tags = {
    Name = "roboshop-dev-eks-private-vpc-igw"
    Env  = "dev"
  }
}
