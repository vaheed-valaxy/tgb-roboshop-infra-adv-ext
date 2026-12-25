locals {
  resource_name = "${var.project}-${var.env}"
  mysql_rds_sg_name = "${local.resource_name}-mysql-rds-sg"

  database_vpc_id  = data.terraform_remote_state.vpc.outputs.database_vpc_id

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
  
}
