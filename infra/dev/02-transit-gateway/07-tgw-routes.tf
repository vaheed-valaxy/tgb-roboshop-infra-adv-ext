# ============================================================
# SPOKE VPCS -> INTERNET THROUGH PUBLIC / EGRESS VPC
#
# More specific propagated routes take precedence.
#
# Internet-bound traffic uses this default route.
# ============================================================

resource "aws_ec2_transit_gateway_route" "spoke_to_egress" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.spoke.id
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.public.id
}
