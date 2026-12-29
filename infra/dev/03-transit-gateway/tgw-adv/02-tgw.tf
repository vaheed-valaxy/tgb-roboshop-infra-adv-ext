# --------------------------------------------------
# Create Transit Gateway 
# --------------------------------------------------
resource "aws_ec2_transit_gateway" "tgw" {
  description = "RoboShop DEV Transit Gateway"
  amazon_side_asn = 64512
  
  dns_support = "enable"
  vpn_ecmp_support = "enable"

  default_route_table_association = "disable"       # We will explicitly associate each VPC attachment with its respective TGW route table
  default_route_table_propagation = "disable"       # We will explicitly configure TGW routes.

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-tgw"
    }
  )
}
