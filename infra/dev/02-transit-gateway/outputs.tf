output "transit_gateway_id" {
  description = "RoboShop DEV Transit Gateway ID"
  value       = aws_ec2_transit_gateway.tgw.id
}

output "tgw_subnet_ids" {
  description = "Transit Gateway attachment subnet IDs"
  value       = module.public_vpc_tgw_subnets.tgw_subnet_ids                                 # aws_subnet.tgw[*].id
}

output "tgw_attachment_vpc_public_route_table_id" {
  description = "VPC Public route table associated with TGW attachment subnets"
  value       = try(module.public_vpc.tgw_attachment_vpc_route_table_id, null)
}

output "tgw_attachment_vpc_private_route_table_id" {
  description = "VPC Private route table associated with TGW attachment subnets"
  value       = try(module.eks_private_vpc.tgw_attachment_vpc_route_table_id, null)
}

output "tgw_attachment_vpc_database_route_table_id" {
  description = "VPC Database route table associated with TGW attachment subnets"
  value       = try(module.database_vpc.tgw_attachment_vpc_route_table_id, null)
}
