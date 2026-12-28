# ============================================================
# PUBLIC VPC ATTACHMENT ASSOCIATION with TGW main RT
# ============================================================
resource "aws_ec2_transit_gateway_route_table_association" "public" {
  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.public.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# ============================================================
# PRIVATE VPC ATTACHMENT ASSOCIATION with TGW main RT
# ============================================================
resource "aws_ec2_transit_gateway_route_table_association" "private" {
  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.private.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# ============================================================
# DATABASE VPC ATTACHMENT ASSOCIATION with TGW main RT
# ============================================================
resource "aws_ec2_transit_gateway_route_table_association" "database" {
  transit_gateway_attachment_id = aws_ec2_transit_gateway_vpc_attachment.database.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}
