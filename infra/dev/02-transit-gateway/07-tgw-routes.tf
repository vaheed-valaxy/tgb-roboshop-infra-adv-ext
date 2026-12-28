# ============================================================
# DEFAULT ROUTE TO PUBLIC VPC
#
# Internet-bound traffic:
#
# EKS Private VPC
#       |
#       v
# Transit Gateway
#       |
#       v
# Public VPC attachment
#       |
#       v
# NAT Instance
#       |
#       v
# Internet Gateway
#       |
#       v
# Internet
# ============================================================

resource "aws_ec2_transit_gateway_route" "default_to_public" {
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.public.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}
