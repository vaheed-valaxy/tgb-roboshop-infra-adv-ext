# ---------------------------------------------------------------------
# VPC outputs
# ---------------------------------------------------------------------
output "public_vpc_id"   { value = module.public_vpc.vpc_id   }
output "private_vpc_id"  { value = module.private_vpc.vpc_id  }
output "database_vpc_id" { value = module.database_vpc.vpc_id }

output "public_vpc_cidr"   { value = module.public_vpc.vpc_cidr   }
output "private_vpc_cidr"  { value = module.private_vpc.vpc_cidr  }
output "database_vpc_cidr" { value = module.database_vpc.vpc_cidr }

output "public_vpc_availability_zones"   { value = module.public_vpc.availability_zones   }
output "private_vpc_availability_zones"  { value = module.private_vpc.availability_zones  }
output "database_vpc_availability_zones" { value = module.database_vpc.availability_zones }

output "public_vpc_public_subnet_cidr"     { value = module.public_vpc.public_subnet_cidr     }
output "private_vpc_private_subnet_cidr"   { value = module.private_vpc.private_subnet_cidr   }
output "database_vpc_database_subnet_cidr" { value = module.database_vpc.database_subnet_cidr }

output "public_vpc_public_subnet_ids"       { value = module.public_vpc.public_subnet_ids     }
output "private_vpc_private_subnet_ids"     { value = module.private_vpc.private_subnet_ids   }
output "database_vpc_database_subnet_ids"   { value = module.database_vpc.database_subnet_ids }
output "private_vpc_private_alb_subnet_ids" { value = module.private_vpc.alb_subnet_ids       }

output "public_vpc_public_route_table_id"       { value = module.public_vpc.public_route_table_id     }
output "private_vpc_private_route_table_id"     { value = module.private_vpc.private_route_table_id   }
output "database_vpc_database_route_table_id"   { value = module.database_vpc.database_route_table_id }
output "private_vpc_private_alb_route_table_id" { value = module.private_vpc.alb_route_table_id       }
