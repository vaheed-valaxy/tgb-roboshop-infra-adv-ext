# Common
variable "project" {}
variable "env" {}
variable "region" {}

# Bastion
variable "ami_id" {}
variable "public_key_name" {}

# Secrets Manager
variable "db_username" {
  type      = string
  sensitive = true
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "rabbitmq_username" {
  type      = string
  sensitive = true
}

variable "rabbitmq_password" {
  type      = string
  sensitive = true
}

# Transit Gateway
variable "tgw_remote_state_s3_bucket"     { default = "roboshop-dev-tfstate-123" }
variable "tgw_remote_state_s3_bucket_key" { default = "platform-addon/transit-gateway/terraform.tfstate" }
