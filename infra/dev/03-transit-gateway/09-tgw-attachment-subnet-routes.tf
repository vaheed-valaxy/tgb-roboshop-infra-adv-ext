# ============================================================
# PUBLIC VPC - TGW ATTACHMENT SUBNET ROUTES
#
# These routes are added to the route table associated with
# Public VPC TGW attachment subnets.
#
# Public TGW Subnets:
#   AZ1: 10.10.41.0/28
#   AZ2: 10.10.42.0/28
#
# Purpose:
#   1. Internet traffic -> NAT Instance
#   2. Private VPC traffic -> TGW
#   3. Database VPC traffic -> TGW
# ============================================================


# ------------------------------------------------------------
# Route 1: Internet traffic -> NAT Instance
#
# Traffic entering the Public VPC from TGW and destined
# for the Internet is forwarded to the NAT Instance ENI.
# ------------------------------------------------------------

resource "aws_route" "public_tgw_subnets_to_nat" {
  route_table_id         = local.tgw_attachment_vpc_public_route_table_id
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id   = local.nat_primary_network_interface_id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.public
  ]
}


# ------------------------------------------------------------
# Route 2: Private EKS VPC traffic -> TGW
#
# Forward traffic destined for the EKS VPC to TGW.
# ------------------------------------------------------------

resource "aws_route" "public_tgw_subnets_to_private_vpc" {
  route_table_id         = local.tgw_attachment_vpc_public_route_table_id
  destination_cidr_block = local.private_vpc_cidr                          # 10.20.0.0/16
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.public,
    aws_ec2_transit_gateway_vpc_attachment.private
  ]
}


# ------------------------------------------------------------
# Route 3: Database VPC traffic -> TGW
#
# Forward traffic destined for the Database VPC to TGW.
# ------------------------------------------------------------

resource "aws_route" "public_tgw_subnets_to_database_vpc" {
  route_table_id         = local.tgw_attachment_vpc_public_route_table_id
  destination_cidr_block = local.database_vpc_cidr                         # 10.30.0.0/16
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.public,
    aws_ec2_transit_gateway_vpc_attachment.database
  ]
}
