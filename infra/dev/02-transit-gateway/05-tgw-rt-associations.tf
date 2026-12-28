# Public VPC association with TGW Route Table
resource "aws_ec2_transit_gateway_route_table_association" "public" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# Private VPC association with TGW Route Table
resource "aws_ec2_transit_gateway_route_table_association" "private" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.private.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}

# Database VPC association with TGW Route Table
resource "aws_ec2_transit_gateway_route_table_association" "database" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.database.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.main.id
}
