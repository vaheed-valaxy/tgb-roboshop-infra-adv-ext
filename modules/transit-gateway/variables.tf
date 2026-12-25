variable "project" { type = string }
variable "env"     { type = string }

variable "vpc_id" {}
variables "availability_zones" {}

variable "tgw_subnet_count" { default = 0 }
variable "tgw_subnet_cidr"  { default = null }

variable "common_tags" { 
  type    = map
  default = {}
}
