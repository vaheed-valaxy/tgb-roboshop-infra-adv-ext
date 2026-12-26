locals {
  resource_name = "${var.project}-${var.env}"

  public_vpc_id     = data.terraform_remote_state.vpc.outputs.public_vpc_id
  public_subnet_ids = data.terraform_remote_state.vpc.outputs.public_vpc_public_subnet_ids
  bastion_sg_name = "${local.resource_name}-bastion-sg"

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
}
