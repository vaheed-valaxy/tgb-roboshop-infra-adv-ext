# ---------------------------------------------
# Create TGW Public Subnets
# ---------------------------------------------
module "public_vpc_tgw_subnets" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"
  
  source = "../../modules/transit-gateway"

  project     = var.project
  env         = var.env
  common_tags = var.common_tags

  tgw_subnet_count = 2
  tgw_subnet_cidr = ["10.10.41.0/28", "10.10.42.0/28"]

  vpc_id             = module.public_vpc.vpc_id
  availability_zones = module.public_vpc.availability_zones
  # vpc_name           = module.public_vpc.vpc_name
}

# ---------------------------------------------
# Create TGW Private Subnets
# ---------------------------------------------
module "eks_private_vpc_tgw_subnets" {
  # source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"

  source = "../../modules/transit-gateway"

  project     = var.project
  env         = var.env
  common_tags = var.common_tags

  tgw_subnet_count = 2
  tgw_subnet_cidr  = ["10.20.41.0/28", "10.20.42.0/28"]

  vpc_id             = module.eks_private_vpc.vpc_id
  availability_zones = module.eks_private_vpc.availability_zones
  # vpc_name           = module.eks_private_vpc.vpc_name
}

# ---------------------------------------------
# Create TGW Database Subnets
# ---------------------------------------------
module "database_vpc_tgw_subnets" {
  # source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"

  source = "../../modules/transit-gateway"
  
  project     = var.project
  env         = var.env
  common_tags = var.common_tags

  tgw_subnet_count = 2
  tgw_subnet_cidr  = ["10.30.41.0/28", "10.30.42.0/28"]

  vpc_id             = module.database_vpc.vpc_id
  availability_zones = module.database_vpc.availability_zones
  # vpc_name           = module.database_vpc.vpc_name
}
