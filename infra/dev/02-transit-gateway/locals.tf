locals {
  resource_name = "${var.project}-${var.env}"
  
  public_vpc_id      = data.terraform_remote_state.vpc.outputs.public_vpc_id
  eks_private_vpc_id = data.terraform_remote_state.vpc.outputs.eks_private_vpc_id
  database_vpc_id    = data.terraform_remote_state.vpc.outputs.database_vpc_id

  eks_private_vpc_cidr = data.terraform_remote_state.vpc.outputs.eks_private_vpc_cidr
  public_subnet_ids    = data.terraform_remote_state.vpc.outputs.public_vpc_public_subnet_ids

  public_vpc_availability_zones      = data.terraform_remote_state.vpc.outputs.public_vpc_availability_zones
  eks_private_vpc_availability_zones = data.terraform_remote_state.vpc.outputs.eks_private_vpc_availability_zones
  database_vpc_availability_zones    = data.terraform_remote_state.vpc.outputs.database_vpc_availability_zones
  
  tgw_attachment_vpc_public_route_table_id      = module.public_vpc_tgw_subnets.tgw_attachment_vpc_route_table_id
  tgw_attachment_vpc_eks_private_route_table_id = module.eks_private_vpc_tgw_subnets.tgw_attachment_vpc_route_table_id
  tgw_attachment_vpc_database_route_table_id    = module.database_vpc_tgw_subnets.tgw_attachment_vpc_route_table_id
  
  
  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
}
