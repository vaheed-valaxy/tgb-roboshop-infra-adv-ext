locals {
  resource_name = "${var.project}-${var.env}"

  private_vpc_id = data.terraform_remote_state.vpc.outputs.private_vpc_id
  alb_sg_name    = "${local.resource_name}-alb-sg"

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
}
