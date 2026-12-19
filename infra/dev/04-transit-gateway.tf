module "public_vpc_tgw" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"       # Give the path to VPC MODULE accordingly

  project = var.project
  env = var.env
  common_tags = local.common_tags

  tgw_subnet_cidr = ["10.100.41.0/28", "10.100.42.0/28"]
  
  vpc_id   = module.public_vpc.vpc_id
  vpc_name = module.public_vpc.vpc_name
  
  internet_gateway_id = module.public_vpc.internet_gateway_id
  availability_zones  = module.public_vpc.availability_zones
  primary_network_interface_id = module.nat_instance.primary_network_interface_id  
}

module "eks_private_vpc_tgw" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"       # Give the path to VPC MODULE accordingly

  project = var.project
  env = var.env
  common_tags = local.common_tags

  tgw_subnet_cidr = ["10.101.41.0/28", "10.101.42.0/28"]
  
  vpc_id   = module.eks_private_vpc.vpc_id
  vpc_name = module.eks_private_vpc.vpc_name
  
  internet_gateway_id = module.eks_private_vpc.internet_gateway_id
  availability_zones  = module.eks_private_vpc.availability_zones
  primary_network_interface_id = module.nat_instance.primary_network_interface_id  
}

module "database_vpc_tgw" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"       # Give the path to VPC MODULE accordingly

  project = var.project
  env = var.env
  common_tags = local.common_tags

  tgw_subnet_cidr = ["10.102.41.0/28", "10.102.42.0/28"]
  
  vpc_id   = module.database_vpc.vpc_id
  vpc_name = module.database_vpc.vpc_name
  
  internet_gateway_id = module.database_vpc.internet_gateway_id
  availability_zones  = module.database_vpc.availability_zones
  primary_network_interface_id = module.nat_instance.primary_network_interface_id  
}
