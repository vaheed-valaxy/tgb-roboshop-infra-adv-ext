module "public_vpc_tgw_subnets" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"

  project     = var.project
  env         = var.env
  common_tags = local.common_tags

  tgw_subnet_count = 2
  tgw_subnet_cidr = ["10.100.41.0/28", "10.100.42.0/28"]

  vpc_id             = module.public_vpc.vpc_id
  vpc_name           = module.public_vpc.vpc_name
  availability_zones = module.public_vpc.availability_zones

  primary_network_interface_id = module.nat_instance.primary_network_interface_id
}

module "eks_private_vpc_tgw_subnets" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"

  project     = var.project
  env         = var.env
  common_tags = local.common_tags

  tgw_subnet_count = 2
  tgw_subnet_cidr  = ["10.200.41.0/28", "10.200.42.0/28"]

  vpc_id             = module.eks_private_vpc.vpc_id
  vpc_name           = module.eks_private_vpc.vpc_name
  availability_zones = module.eks_private_vpc.availability_zones

  # Do not pass the NAT instance ENI here.
}

module "database_vpc_tgw_subnets" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"

  project     = var.project
  env         = var.env
  common_tags = local.common_tags

  tgw_subnet_count = 2
  tgw_subnet_cidr  = ["10.300.41.0/28", "10.300.42.0/28"]

  vpc_id             = module.database_vpc.vpc_id
  vpc_name           = module.database_vpc.vpc_name
  availability_zones = module.database_vpc.availability_zones
}
