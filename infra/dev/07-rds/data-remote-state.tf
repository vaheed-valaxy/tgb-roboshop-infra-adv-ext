# --------------------------------------------------------------------
# Read existing AWS Secrets Manager Secret (which is already created)
# --------------------------------------------------------------------
data "aws_secretsmanager_secret" "roboshop_secret" {
  name = local.aws_secret_name
}

data "aws_secretsmanager_secret_version" "roboshop_secret_value" {
  secret_id = data.aws_secretsmanager_secret.roboshop_secret.id
}

# --------------------------------------------------------------------
# Reference the Remote State from VPC
# --------------------------------------------------------------------
data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket = var.remote_state_s3_bucket                               # Name of the remote S3 bucket where the VPC state is stored
    key    = var.vpc_remote_state_s3_bucket_key                       # Path to the VPC tfstate file within the bucket
    region = var.region                                               # Region where the S3 bucket and DynamoDB table exist
  }
}

# --------------------------------------------------------------------
# Reference the Remote State from BASTION
# --------------------------------------------------------------------
data "terraform_remote_state" "bastion" {
  backend = "s3"

  config = {
    bucket = var.remote_state_s3_bucket                               # Name of the remote S3 bucket where the BASTION state is stored
    key    = var.bastion_remote_state_s3_bucket_key                   # Path to the BASTION tfstate file within the bucket
    region = var.region                                               # Region where the S3 bucket and DynamoDB table exist
  }
}

# --------------------------------------------------------------------
# Reference the Remote State from BASTION
# --------------------------------------------------------------------
data "terraform_remote_state" "eks" {
  backend = "s3"

  config = {
    bucket = var.remote_state_s3_bucket                               # Name of the remote S3 bucket where the EKS state is stored
    key    = var.eks_remote_state_s3_bucket_key                       # Path to the EKS tfstate file within the bucket
    region = var.region                                               # Region where the S3 bucket and DynamoDB table exist
  }
}
