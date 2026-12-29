locals {
  resource_name = "${var.project}-${var.env}"
  
  public_vpc_id   = data.terraform_remote_state.vpc.outputs.public_vpc_id
  private_vpc_id  = data.terraform_remote_state.vpc.outputs.private_vpc_id
  database_vpc_id = data.terraform_remote_state.vpc.outputs.database_vpc_id

  public_vpc_cidr   = data.terraform_remote_state.vpc.outputs.public_vpc_cidr
  private_vpc_cidr  = data.terraform_remote_state.vpc.outputs.private_vpc_cidr
  database_vpc_cidr = data.terraform_remote_state.vpc.outputs.database_vpc_cidr
  
  public_subnet_ids      = data.terraform_remote_state.vpc.outputs.public_vpc_public_subnet_ids
  private_subnet_ids     = data.terraform_remote_state.vpc.outputs.private_vpc_private_subnet_ids
  database_subnet_ids    = data.terraform_remote_state.vpc.outputs.database_vpc_database_subnet_ids
  private_alb_subnet_ids = data.terraform_remote_state.vpc.outputs.private_vpc_private_alb_subnet_ids
  
  public_route_table_id      = data.terraform_remote_state.vpc.outputs.public_vpc_public_route_table_id
  private_route_table_id     = data.terraform_remote_state.vpc.outputs.private_vpc_private_route_table_id
  database_route_table_id    = data.terraform_remote_state.vpc.outputs.database_vpc_database_route_table_id
  private_alb_route_table_id = data.terraform_remote_state.vpc.outputs.private_vpc_private_alb_route_table_id

  public_vpc_availability_zones   = data.terraform_remote_state.vpc.outputs.public_vpc_availability_zones
  private_vpc_availability_zones  = data.terraform_remote_state.vpc.outputs.private_vpc_availability_zones
  database_vpc_availability_zones = data.terraform_remote_state.vpc.outputs.database_vpc_availability_zones
  
  tgw_attachment_vpc_public_route_table_id   = module.public_vpc_tgw_subnets.tgw_attachment_vpc_route_table_id
  tgw_attachment_vpc_private_route_table_id  = module.private_vpc_tgw_subnets.tgw_attachment_vpc_route_table_id
  tgw_attachment_vpc_database_route_table_id = module.database_vpc_tgw_subnets.tgw_attachment_vpc_route_table_id

  nat_primary_network_interface_id = data.terraform_remote_state.nat_instance.outputs.nat_primary_network_interface_id
  
  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
  
}

