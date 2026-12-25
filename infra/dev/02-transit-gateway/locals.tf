locals {
  resource_name = "${var.project}-${var.env}"
  
  public_vpc_id   = data.terraform_remote_state.vpc.outputs.public_vpc_id
  eks_private_id  = data.terraform_remote_state.vpc.outputs.eks_private_vpc_id
  database_vpc_id = data.terraform_remote_state.vpc.outputs.database_vpc_id

  eks_private_vpc_cidr = data.terraform_remote_state.vpc.outputs.eks_private_vpc_cidr
  public_subnet_ids    = data.terraform_remote_state.vpc.outputs.public_vpc_public_subnet_ids
  
  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }
}
