variable "project" { default = "roboshop"  }
variable "env"     { default = "dev"       }
variable "region"  { default = "us-east-1" }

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
