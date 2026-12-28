resource "aws_ec2_transit_gateway_route_table" "main" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-spoke-tgw-rt"
    }
  )
}
