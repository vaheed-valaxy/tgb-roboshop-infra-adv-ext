# VPC-MODULE Calling

module "public_vpc" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/vpc"       # Give the path to VPC MODULE accordingly

  vpc_name              = "roboshop_egress_vpc"

  # All the counts should be same 
  azs_count             = 2
  public_subnet_count   = 2
  # tgw_subnet_count      = 2

  # No Private and Database Subnets
  private_subnet_count  = 0
  database_subnet_count = 0

  vpc_cidr             = "10.100.0.0/16"
  public_subnet_cidr   = ["10.100.1.0/24", "10.100.2.0/24"]
  # tgw_subnet_cidr      = ["10.100.41.0/28", "10.100.42.0/28"]

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  # EKS-VPC only (skip for normal VPC)
  # eks_cluster_name            = local.eks_cluster_name
  # eks_vpc_public_subnet_tags  = local.eks_vpc_public_subnet_tags       # For ELB (external) purpose
  # eks_vpc_private_subnet_tags = local.eks_vpc_private_subnet_tags      # For ELB (internal) purpose
}

module "eks_private_vpc" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/vpc"       # Give the path to VPC MODULE accordingly

  vpc_name              = "roboshop_eks_vpc"

  # All the counts should be same 
  azs_count             = 2
  private_subnet_count  = 2
  # tgw_subnet_count      = 2

  # No Public and Database Subnets
  public_subnet_count   = 0
  database_subnet_count = 0

  vpc_cidr             = "10.101.0.0/16"
  private_subnet_cidr  = ["10.101.11.0/24", "10.101.12.0/24"]
  # tgw_subnet_cidr      = ["10.101.41.0/28", "10.101.42.0/28"]

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  # EKS-VPC only (skip for normal VPC)
   eks_cluster_name            = local.eks_cluster_name
   eks_vpc_private_subnet_tags = local.eks_vpc_private_subnet_tags      # For ELB (internal) purpose

  # eks_vpc_public_subnet_tags  = local.eks_vpc_public_subnet_tags       # For ELB (external) purpose 
}

module "database_vpc" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/vpc"       # Give the path to VPC MODULE accordingly

  vpc_name              = "roboshop_database_vpc"

  # All the counts should be same 
  azs_count             = 2
  database_subnet_count = 2
  # tgw_subnet_count      = 2

  # No Private and Database Subnets
  public_subnet_count   = 0
  private_subnet_count  = 0
  
  vpc_cidr             = "10.102.0.0/16"
  database_subnet_cidr = ["10.102.21.0/24", "10.102.22.0/24"]
  # tgw_subnet_cidr      = ["10.102.41.0/28", "10.102.42.0/28"]

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  # EKS-VPC only (skip for normal VPC)
  # eks_cluster_name            = local.eks_cluster_name
  # eks_vpc_public_subnet_tags  = local.eks_vpc_public_subnet_tags       # For ELB (external) purpose
  # eks_vpc_private_subnet_tags = local.eks_vpc_private_subnet_tags      # For ELB (internal) purpose
}
