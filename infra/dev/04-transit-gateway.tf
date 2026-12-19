module "public_vpc_tgw" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"       # Give the path to VPC MODULE accordingly

  project = var.project
  env = var.env
  common_tags = local.common_tags

  tgw_subnet_cidr = ["10.100.41.0/28", "10.100.42.0/28"]
  
  vpc_id   = module.vpc.vpc_id
  vpc_name = module.vpc.vpc_name
  
  internet_gateway_id = module.vpc.internet_gateway_id
  availability_zones  = module.vpc.availability_zones
  primary_network_interface_id = module.nat_instance.primary_network_interface_id  
}

module "private_eks_vpc_tgw" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"       # Give the path to VPC MODULE accordingly

  project = var.project
  env = var.env
  common_tags = local.common_tags

  tgw_subnet_cidr = ["10.101.41.0/28", "10.101.42.0/28"]
  
  vpc_id   = module.vpc.vpc_id
  vpc_name = module.vpc.vpc_name
  
  internet_gateway_id = module.vpc.internet_gateway_id
  availability_zones  = module.vpc.availability_zones
  primary_network_interface_id = module.nat_instance.primary_network_interface_id  
}

module "private_eks_vpc_tgw" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/transit-gateway"       # Give the path to VPC MODULE accordingly

  project = var.project
  env = var.env
  common_tags = local.common_tags

  tgw_subnet_cidr = ["10.102.41.0/28", "10.102.42.0/28"]
  
  vpc_id   = module.vpc.vpc_id
  vpc_name = module.vpc.vpc_name
  
  internet_gateway_id = module.vpc.internet_gateway_id
  availability_zones  = module.vpc.availability_zones
  primary_network_interface_id = module.nat_instance.primary_network_interface_id  
}
