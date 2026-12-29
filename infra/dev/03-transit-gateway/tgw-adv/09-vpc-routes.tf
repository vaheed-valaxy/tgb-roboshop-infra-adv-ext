# ==================================================
# PUBLIC VPC TGW ROUTE TABLE
# ==================================================

# Public VPC -> Private VPC (EKS VPC)
resource "aws_ec2_transit_gateway_route" "public_to_private" {
  destination_cidr_block = "10.20.0.0/16"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.public.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
}

# Public VPC -> Database VPC
resource "aws_ec2_transit_gateway_route" "public_to_database" {
  destination_cidr_block = "10.30.0.0/16"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.public.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
}

# ==================================================
# PRIVATE VPC (EKS VPC) TGW ROUTE TABLE
# ==================================================

# Private VPC (EKS VPC) -> Database VPC
resource "aws_ec2_transit_gateway_route" "private_to_database" {
  destination_cidr_block = "10.30.0.0/16"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.private.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
}

# Private VPC (EKS VPC) -> Internet through Public VPC
resource "aws_ec2_transit_gateway_route" "private_to_public" {
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.private.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
}

# ==================================================
# DATABASE VPC TGW ROUTE TABLE
# ==================================================

# Database VPC -> Private VPC (EKS VPC)
resource "aws_ec2_transit_gateway_route" "database_to_private" {
  destination_cidr_block = "10.20.0.0/16"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.database.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
}

# Database VPC -> PUBLIC VPC
resource "aws_ec2_transit_gateway_route" "database_to_public" {
  destination_cidr_block = "10.10.0.0/16"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.database.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
}
