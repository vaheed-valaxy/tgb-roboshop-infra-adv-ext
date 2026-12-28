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
# Reference the Remote State from NAT INSTANCE
# --------------------------------------------------------------------
data "terraform_remote_state" "nat_instance" {
  backend = "s3"

  config = {
    bucket = var.remote_state_s3_bucket                               # Name of the remote S3 bucket where the NAT INSTANCE state is stored
    key    = var.nat_instance_remote_state_s3_bucket_key              # Path to the NAT INSTANCE tfstate file within the bucket
    region = var.region                                               # Region where the S3 bucket and DynamoDB table exist
  }
}
