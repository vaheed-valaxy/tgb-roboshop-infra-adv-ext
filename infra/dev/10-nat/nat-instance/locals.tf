locals {
  resource_name = "${var.project}-${var.env}"
  
  public_vpc_id   = data.terraform_remote_state.vpc.outputs.public_vpc_id
  private_vpc_cidr  = data.terraform_remote_state.vpc.outputs.private_vpc_cidr
}
