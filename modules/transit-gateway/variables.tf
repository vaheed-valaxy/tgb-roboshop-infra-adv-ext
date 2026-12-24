variable "project" { type = string }
variable "env"     { type = string }

variable "tgw_subnet_count" { defualt = 0 }
variable "tgw_subnet_cidr"  { default = null }

variable "common_tags" { 
  type    = map
  default = {}
}
