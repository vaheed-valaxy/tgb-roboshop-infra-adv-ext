locals {
  resource_name = "${var.project}-${var.env}"
  mysql_rds_sg_name = "${local.resource_name}-mysql-rds-sg"

  database_vpc_id  = data.terraform_remote_state.vpc.outputs.database_vpc_id
  
  bastion_sg_id = data.terraform_remote_state.bastion.outputs.bastion_sg_id

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
  
}
