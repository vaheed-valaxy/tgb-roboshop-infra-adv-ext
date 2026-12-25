variable "project" { default = "roboshop" }
variable "env"     { default = "dev" }
variable "region"  { default = "us-east-1" }
variable "vpc_id"  { default = null }
variable "ami_id"  { default = "ami-0ea87431b78a82070" }
variable "public_key_name" { default = "us-east-1" }

variable "remote_state_s3_bucket"     { default = "roboshop-dev-tfstate-123" }       # To read VPC and EKS output values
variable "remote_state_s3_bucket_key" { default = "roboshop-vpc-eks/terraform.tfstate" }
  
variable "common_tags" {
  type    = map(string)
  default = {}
}
variable "availability_zones" {
  type    = list(string)
  default = []

  validation {
    condition     = length(var.availability_zones) >= var.tgw_subnet_count
    error_message = "availability_zones must contain at least tgw_subnet_count AZs."
  }
}

variable "tgw_subnet_count" {
  type    = number
  default = 0

  validation {
    condition     = var.tgw_subnet_count >= 0
    error_message = "tgw_subnet_count cannot be negative."
  }
}

variable "tgw_subnet_cidr" {
  type    = list(string)
  default = []

  validation {
    condition     = length(var.tgw_subnet_cidr) == var.tgw_subnet_count
    error_message = "tgw_subnet_cidr length must equal tgw_subnet_count."
  }
}


