variable "project" { default = "roboshop"  }
variable "env"     { default = "dev"       }
variable "region"  { default = "us-east-1" }

variable "remote_state_s3_bucket"             { default = "roboshop-dev-tfstate-123"  }       
variable "vpc_remote_state_s3_bucket_key"     { default = "vpc/terraform.tfstate"     }
variable "bastion_remote_state_s3_bucket_key" { default = "bastion/terraform.tfstate" }
variable "eks_remote_state_s3_bucket_key"     { default = "eks/terraform.tfstate"     }  
