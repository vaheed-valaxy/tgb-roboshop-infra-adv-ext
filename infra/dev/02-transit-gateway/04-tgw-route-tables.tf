# --------------------------------------------------
# Public VPC TGW Route Table
# --------------------------------------------------
resource "aws_ec2_transit_gateway_route_table" "public" {

  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-public-tgw-rt"
    }
  )
}

# --------------------------------------------------
# EKS VPC TGW Route Table
# --------------------------------------------------
resource "aws_ec2_transit_gateway_route_table" "eks" {

  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-private-tgw-rt"
    }
  )
}

# --------------------------------------------------
# Database VPC TGW Route Table
# --------------------------------------------------
resource "aws_ec2_transit_gateway_route_table" "database" {

  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-database-tgw-rt"
    }
  )
}
