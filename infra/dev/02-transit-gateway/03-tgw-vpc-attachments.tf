# -----------------------------------------------------------
# Public / Egress VPC attachment 
# -----------------------------------------------------------
resource "aws_ec2_transit_gateway_vpc_attachment" "public" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id = local.public_vpc_id
  subnet_ids = module.public_vpc_tgw_subnets.tgw_subnet_ids
  
  dns_support  = "enable"
  ipv6_support = "disable"

  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-public-vpc-tgw-attachment"
    }
  )
}

# -----------------------------------------------------------
# EKS Private VPC attachment
# -----------------------------------------------------------
resource "aws_ec2_transit_gateway_vpc_attachment" "private" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id = local.private_vpc_id
  subnet_ids = module.private_vpc_tgw_subnets.tgw_subnet_ids
  
  dns_support  = "enable"
  ipv6_support = "disable"

  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-private-vpc-tgw-attachment"
    }
  )
}

# --------------------------------------------------------------
# Database VPC attachment
# --------------------------------------------------------------
resource "aws_ec2_transit_gateway_vpc_attachment" "database" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id = local.database_vpc_id
  subnet_ids = module.database_vpc_tgw_subnets.tgw_subnet_ids

  dns_support  = "enable"
  ipv6_support = "disable"

  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-database-vpc-tgw-attachment"
    }
  )
}
