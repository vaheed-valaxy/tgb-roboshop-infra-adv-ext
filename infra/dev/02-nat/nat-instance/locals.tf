locals {
  resource_name = "${var.project}-${var.env}"
  
  public_vpc_id     = data.terraform_remote_state.vpc.outputs.public_vpc_id
  public_subnet_ids = data.terraform_remote_state.vpc.outputs.public_vpc_public_subnet_ids
  private_vpc_cidr  = data.terraform_remote_state.vpc.outputs.private_vpc_cidr

  # tgw_attachment_vpc_public_route_table_id = data.terraform_remote_state.tgw.outputs.tgw_attachment_vpc_public_route_table_id
  
  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
  
}
