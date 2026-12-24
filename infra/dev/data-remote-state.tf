# Read existing AWS Secrets Manager Secret (which is already created)
data "aws_secretsmanager_secret" "roboshop_secret" {
  name = local.aws_secret_name
}

data "aws_secretsmanager_secret_version" "roboshop_secret_value" {
  secret_id = data.aws_secretsmanager_secret.roboshop_secret.id
}

# --------------------------------------------------------------------
# Reference the Remote State (Transit Gateway)
# --------------------------------------------------------------------
data "terraform_remote_state" "tgw" {
  backend = "s3"

  config = {
    bucket = var.tgw_remote_state_s3_bucket                           # Name of the remote S3 bucket where the EKS state is stored
    key    = var.tgw_remote_state_s3_bucket_key                       # Path to the EKS tfstate file within the bucket
    region = var.region                                               # Region where the S3 bucket and DynamoDB table exist
  }
}
