output "mysql_rds_address"  { value = module.rds.rds_address  } 
output "mysql_rds_endpoint" { value = module.rds.rds_endpoint }

output "mysql_rds_security_group_id" { value = module.rds_mysql_sg.sg_id        }
output "mysql_rds_availability_zone" { value = module.rds.rds_availability_zone }
