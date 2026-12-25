locals {
  resource_name = "${var.project}-${var.env}"
  
  aws_secret_name = "/${var.project}/${var.env}/secret-credentials"      # /roboshop/dev/secret-credentials

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
}
