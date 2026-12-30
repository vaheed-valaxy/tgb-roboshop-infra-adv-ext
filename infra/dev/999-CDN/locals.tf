locals {

  s3_bucket_name = "${var.project}-${var.env}-frontend-789"         # roboshop-dev-frontend-789
  
  vpc_id = data.terraform_remote_state.vpc.outputs.private_vpc_id   # Private VPC ID
  
  alb_arn      = data.terraform_remote_state.alb.outputs.alb_arn
  alb_dns_name = data.terraform_remote_state.alb.outputs.alb_dns_name
  internal_alb_sg_id = data.terraform_remote_state.alb.outputs.alb_sg_id

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }

}
