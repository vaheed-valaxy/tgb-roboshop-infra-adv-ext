# ----------------------------------------------------------------------
# Associate Public VPC attachment with Public TGW Route Table
# ----------------------------------------------------------------------
resource "aws_ec2_transit_gateway_route_table_association" "public" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.public.id
}

# ----------------------------------------------------------------------
# Associate Private EKS VPC attachment with EKS TGW Route Table
# ----------------------------------------------------------------------
resource "aws_ec2_transit_gateway_route_table_association" "private" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.private.id
}

# ----------------------------------------------------------------------
# Associate Database VPC attachment with Database TGW Route Table
# ----------------------------------------------------------------------
resource "aws_ec2_transit_gateway_route_table_association" "database" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.database.id
}
