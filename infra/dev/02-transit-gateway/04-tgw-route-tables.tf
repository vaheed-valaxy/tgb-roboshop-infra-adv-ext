# ============================================================
# SPOKE TGW ROUTE TABLE
#
# Used by:
# - EKS VPC
# - Database VPC
# - Future VPCs following the same spoke policy
# ============================================================

resource "aws_ec2_transit_gateway_route_table" "spoke" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-spoke-tgw-rt"
    }
  )
}


# ============================================================
# EGRESS TGW ROUTE TABLE
#
# Used by:
# - Public / Egress VPC
# - Bastion
# - NAT instance return traffic
# ============================================================

resource "aws_ec2_transit_gateway_route_table" "egress" {
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.resource_name}-egress-tgw-rt"
    }
  )
}
