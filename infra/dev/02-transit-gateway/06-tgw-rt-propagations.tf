# ============================================================
# PUBLIC VPC PROPAGATION
#
# Advertise Public VPC CIDR to Spoke RT.
#
# Spoke VPCs can find the Public VPC.
# ============================================================

resource "aws_ec2_transit_gateway_route_table_propagation" "public_to_spoke" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.spoke.id
}

# ============================================================
# PRIVATE VPC PROPAGATION TO SPOKE RT
#
# Advertise Private VPC CIDR to Spoke RT.
#
# Database VPC can find the Private VPC.
# ============================================================

resource "aws_ec2_transit_gateway_route_table_propagation" "private_to_spoke" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.spoke.id
}


# ============================================================
# EKS VPC PROPAGATION
#
# Advertise EKS VPC CIDR to Egress RT.
#
# Public VPC can find the EKS VPC.
# ============================================================

resource "aws_ec2_transit_gateway_route_table_propagation" "private_to_egress" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.egress.id
}


# ============================================================
# DATABASE VPC PROPAGATION
#
# Advertise Database VPC CIDR to Spoke RT.
#
# EKS VPC can find the Database VPC.
# ============================================================

resource "aws_ec2_transit_gateway_route_table_propagation" "database_to_spoke" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.spoke.id
}


# ============================================================
# DATABASE VPC PROPAGATION
#
# Advertise Database VPC CIDR to Egress RT.
#
# Public VPC / Bastion can find the Database VPC.
# ============================================================

resource "aws_ec2_transit_gateway_route_table_propagation" "database_to_egress" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.egress.id
}
