locals {
  resource_name = "${var.project}-${var.env}"
  mysql_rds_sg_name = "${local.resource_name}-mysql-rds-sg"
}
