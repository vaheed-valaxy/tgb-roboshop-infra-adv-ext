locals {
  resource_name = "${var.project}-${var.env}"

  alb_name    = "${local.resource_name}-alb"
  alb_sg_name = "${local.resource_name}-alb-sg"

  private_vpc_id = data.terraform_remote_state.vpc.outputs.private_vpc_id
  private_subnet_ids = data.terraform_remote_state.vpc.outputs.private_vpc_private_subnet_ids
  
  eks_node_security_group_id = data.terraform_remote_state.eks.outputs.node_security_group_id

  common_tags = {
    Project     = var.project
    Environment = var.env
    Terraform   = "True"
  }

  # ------------------------------------------------------------------------
  # Roboshop Micro services
  # ------------------------------------------------------------------------
  roboshop_microservices = {
    catalogue = {
      tg_name       = "${local.resource_name}-catalogue-tg"
      port          = 8080
      health_path   = "/health"
      path_patterns = ["/api/catalogue", "/api/catalogue/*"]                # ["/api/catalogue*"]
      priority      = 100

      url_rewrite = {
        regex   = "^/api/catalogue/?(.*)$"
        replace = "/$1"
      }
    }

    user = {
      tg_name       = "${local.resource_name}-user-tg"
      port          = 8080
      health_path   = "/health"
      path_patterns = ["/api/user", "/api/user/*"]                          # ["/api/user*"]   
      priority      = 110

      url_rewrite = {
        regex   = "^/api/user/?(.*)$"
        replace = "/$1"
      }
    }

    cart = {
      tg_name       = "${local.resource_name}-cart-tg"
      port          = 8080
      health_path   = "/health"
      path_patterns = ["/api/cart", "/api/cart/*"]                          # ["/api/cart*"]  
      priority      = 120

      url_rewrite = {
        regex   = "^/api/cart/?(.*)$"
        replace = "/$1"
      }
    }

    shipping = {
      tg_name       = "${local.resource_name}-shipping-tg"
      port          = 8080
      health_path   = "/health"
      path_patterns = ["/api/shipping", "/api/shipping/*"]                    # ["/api/shipping*"]  
      priority      = 130

      url_rewrite = {
        regex   = "^/api/shipping/?(.*)$"
        replace = "/$1"
      }
    }

    payment = {
      tg_name       = "${local.resource_name}-payment-tg"
      port          = 8080
      health_path   = "/health"
      path_patterns = ["/api/payment", "/api/payment/*"]                      # ["/api/payment*"]  
      priority      = 140

      url_rewrite = {
        regex   = "^/api/payment/?(.*)$"
        replace = "/$1"
      }
    }
  }
  
}
