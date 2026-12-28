# ============================================================
# PUBLIC VPC PROPAGATION
#
# Advertise Public VPC CIDR to Main TGW RT.
#
# 10.10.0.0/16 -> Public attachment
# ============================================================
resource "aws_ec2_transit_gateway_route_table_propagation" "public" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# ============================================================
# PRIVATE VPC PROPAGATION
#
# Advertise Private VPC CIDR to Main TGW RT.
#
# 10.20.0.0/16 -> Private attachment
# ============================================================
resource "aws_ec2_transit_gateway_route_table_propagation" "private" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# ============================================================
# DATABASE VPC PROPAGATION
#
# Advertise Database VPC CIDR to Main TGW RT.
#
# 10.30.0.0/16 -> Database attachment
# ============================================================
resource "aws_ec2_transit_gateway_route_table_propagation" "database" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}
