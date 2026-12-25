variable "project" { default = "roboshop" }
variable "env"     { default = "dev" }
variable "region"  { default = "us-east-1" }

variable "vpc_id"  { default = null }
variable "ami_id"  { default = "ami-0ea87431b78a82070" }
variable "public_key_name" { default = "us-east-1" }

variable "remote_state_s3_bucket"         { default = "roboshop-dev-tfstate-123" }       # To read VPC output values
variable "vpc_remote_state_s3_bucket_key" { default = "vpc/terraform.tfstate" }
