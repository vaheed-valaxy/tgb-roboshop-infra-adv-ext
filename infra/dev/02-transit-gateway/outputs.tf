output "nat_primary_network_interface_id" {
  description = "NAT Primary Network Interface ID"
  value       = module.nat_instance.primary_network_interface_id
}
  
output "transit_gateway_id" {
  description = "RoboShop DEV Transit Gateway ID"
  value       = aws_ec2_transit_gateway.tgw.id
}

output "tgw_public_subnet_ids" {
  description = "Transit Gateway attachment subnet IDs"
  value       = module.public_vpc_tgw_subnets.tgw_subnet_ids                             # aws_subnet.tgw[*].id
}

output "tgw_private_subnet_ids" {
  description = "Transit Gateway attachment subnet IDs"
  value       = module.private_vpc_tgw_subnets.tgw_subnet_ids                            # aws_subnet.tgw[*].id
}

output "tgw_database_subnet_ids" {
  description = "Transit Gateway attachment subnet IDs"
  value       = module.database_vpc_tgw_subnets.tgw_subnet_ids                            # aws_subnet.tgw[*].id
}

output "tgw_attachment_vpc_public_route_table_id" {
  description = "VPC Public route table associated with TGW attachment subnets"
  value       = try(local.tgw_attachment_vpc_public_route_table_id, null)
}

output "tgw_attachment_vpc_private_route_table_id" {
  description = "VPC Private route table associated with TGW attachment subnets"
  value       = try(local.tgw_attachment_vpc_private_route_table_id, null)
}

output "tgw_attachment_vpc_database_route_table_id" {
  description = "VPC Database route table associated with TGW attachment subnets"
  value       = try(local.tgw_attachment_vpc_database_route_table_id, null)
}
