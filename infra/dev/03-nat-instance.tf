module "transit-gateway" {
  # This module is calling only for "tgw_attachment_vpc_route_table_id" (which is output of a transit-gateway module)
  
  source = "../../modules/transit-gateway"

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags

  vpc_id = module.public_vpc.vpc_id
  tgw_subnet_count = 0
}

# NAT-INSTANCE Module Calling
module "nat_instance" {
  source = "git::https://github.com/vaheedgit26/Infra-1.0.git//modules/nat-instance"
 
  vpc_id                                  = module.public_vpc.vpc_id
  source_cidrs                            = [module.eks_private_vpc.vpc_cidr]                # eks_private_vpc cidr  and/or database_vpc cidr 
  ami_id                                  = var.ami_id            # "ami-0ddfba243cbee3768" 
  public_key_name                         = var.public_key_name   # "us-east-1"
  instance_type                           = "t3.micro"            # var.instance_type

  public_subnet_ID_to_launch_nat_instance = module.public_vpc.public_subnet_ids[0]
  public_subnet_cidr                      = module.public_vpc.public_subnet_cidr         # for private instance sg purpose
  private_subnet_cidr                     = module.eks_private_vpc.private_subnet_cidr   # for database instance sg purpose
  # private_subnet_ids                    = local.private_subnet_ids                     # module.eks_private_vpc.private_subnet_ids 

  root_volume_size                        = 8       # ( default: 8 )
  # private_route_table_id                  = module.eks_private_vpc.private_route_table_id                      # Private-to-NAT purpose
  # database_route_table_id                 = module.database_vpc.database_route_table_id                        # Database-to-NAT purpose
  
  tgw_attachment_vpc_route_table_id = module.transit-gateway.tgw_attachment_vpc_route_table_id                   # TGW-to-NAT purpose

  remote_ip_to_connect_nat_instance = "0.0.0.0/0"      # For nat-instance sg  # "${var.remote_ip_to_connect_nat_instance}/32"

  # is_nat_instance = true
  # is_eip_required = true

  project      = var.project
  env          = var.env
  common_tags  = local.common_tags
}
