locals {
  resource_name = "${var.project}-${var.env}"
  mysql_rds_sg_name = "${local.resource_name}-mysql-rds-sg"

  database_vpc_id     = data.terraform_remote_state.vpc.outputs.database_vpc_id
  database_subnet_ids = data.terraform_remote_state.vpc.outputs.database_vpc_database_subnet_ids
  
  bastion_sg_id = data.terraform_remote_state.bastion.outputs.bastion_sg_id
  eks_node_security_group_id = data.terraform_remote_state.eks.outputs.node_security_group_id

  aws_secret_name = "/${var.project}/${var.env}/secret-credentials"      # /roboshop/dev/secret-credentials

  identifier            = "${local.resource_name}-mysql"
  rds_availability_zone = data.terraform_remote_state.vpc.outputs.database_vpc_availability_zones[0]  
  roboshop_secret_json  = jsondecode(data.aws_secretsmanager_secret_version.roboshop_secret_value.secret_string)
  db_subnet_group_name  = "${local.resource_name}-mysql-rds-db-subnet-group"

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
  
}
