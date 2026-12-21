
# VPC: "10.100.0.0./16"
# Public Subnets:   ["10.100.1.0./16", "10.100.2.0/16"]
# Private Subnets:  ["10.100.11.0./16", "10.100.12.0/16"]
# Database Subnets: ["10.100.21.0./16", "10.100.22.0/16"]
# ALB Subnets: ["10.100.31.0./16", "10.100.32.0/16"]
# TGW Subnets: ["10.100.41.0./16", "10.100.42.0/16"]

module "public_vpc" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/vpc"       # Give the path to VPC MODULE accordingly

  vpc_name              = "roboshop_public_vpc"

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
  azs_count = 2
  private_subnet_count     = 2
  alb_private_subnet_count = 2
  # tgw_subnet_count      = 2

  # No Public and Database Subnets
  public_subnet_count   = 0
  database_subnet_count = 0

  vpc_cidr             = "10.200.0.0/16"
  private_subnet_cidr  = ["10.200.11.0/24", "10.200.12.0/24"]
  alb_private_subnet_cidr = ["10.200.31.0/24", "10.200.32.0/24"]
  # tgw_subnet_cidr      = ["10.200.41.0/28", "10.200.42.0/28"]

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
  
  vpc_cidr             = "10.300.0.0/16"
  database_subnet_cidr = ["10.300.21.0/24", "10.300.22.0/24"]
  # tgw_subnet_cidr      = ["10.300.41.0/28", "10.300.42.0/28"]

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  # EKS-VPC only (skip for normal VPC)
  # eks_cluster_name            = local.eks_cluster_name
  # eks_vpc_public_subnet_tags  = local.eks_vpc_public_subnet_tags       # For ELB (external) purpose
  # eks_vpc_private_subnet_tags = local.eks_vpc_private_subnet_tags      # For ELB (internal) purpose
}
