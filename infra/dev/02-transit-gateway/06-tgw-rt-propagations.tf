# ============================================================
# PUBLIC VPC PROPAGATION
# ============================================================
resource "aws_ec2_transit_gateway_route_table_propagation" "public" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# ============================================================
# PRIVATE VPC PROPAGATION
# ============================================================
resource "aws_ec2_transit_gateway_route_table_propagation" "private" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# ============================================================
# DATABASE VPC PROPAGATION
# ============================================================
resource "aws_ec2_transit_gateway_route_table_propagation" "database" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}
