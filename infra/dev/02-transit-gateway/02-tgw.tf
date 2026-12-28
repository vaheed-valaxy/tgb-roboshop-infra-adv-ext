# --------------------------------------------------
# Create Transit Gateway 
# --------------------------------------------------
resource "aws_ec2_transit_gateway" "tgw" {
  description = "RoboShop DEV Transit Gateway"
  amazon_side_asn = 64512
  
  dns_support = "enable"
  vpn_ecmp_support = "enable"

  default_route_table_association = "disable"       # Explicitly control which attachments use which RT.
  default_route_table_propagation = "disable"       # Explicitly control where VPC CIDRs are advertised.

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-tgw"
    }
  )
}
