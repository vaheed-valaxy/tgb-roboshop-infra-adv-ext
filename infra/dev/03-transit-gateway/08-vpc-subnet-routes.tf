# ============================================================
# PUBLIC VPC ROUTES
#
# Public subnets:
#   - EKS VPC traffic -> TGW
#   - Database VPC traffic -> TGW
#
# Existing default route to IGW remains unchanged.
# ============================================================

resource "aws_route" "public_to_private_vpc" {
  route_table_id         = local.public_route_table_id
  destination_cidr_block = local.private_vpc_cidr                 # "10.20.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.public,
    aws_ec2_transit_gateway_vpc_attachment.private
  ]
}

resource "aws_route" "public_to_database_vpc" {
  route_table_id         = local.public_route_table_id
  destination_cidr_block = local.database_vpc_cidr                # "10.30.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.public,
    aws_ec2_transit_gateway_vpc_attachment.database
  ]
}


# ============================================================
# PRIVATE EKS WORKLOAD SUBNET ROUTES
#
# All outbound traffic goes to TGW.
# TGW sends internet-bound traffic to Public VPC.
# More-specific propagated routes handle other VPCs.
# ============================================================

resource "aws_route" "private_to_database_vpc" {
  route_table_id         = local.private_route_table_id
  destination_cidr_block = "10.30.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.private
  ]
}

resource "aws_route" "private_to_tgw" {
  route_table_id         = local.private_route_table_id
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.private
  ]
}


# ============================================================
# INTERNAL ALB SUBNET ROUTES
#
# ALB targets are in the same VPC.
# The VPC local route handles ALB-to-target communication.
#
# Add Public VPC route for clients originating from Public VPC.
# Not needed if traffic is originating from Cloudfront
# ============================================================

resource "aws_route" "alb_to_public_vpc" {
  route_table_id         = local.private_alb_route_table_id
  destination_cidr_block = local.public_vpc_cidr                        # "10.10.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.private,
    aws_ec2_transit_gateway_vpc_attachment.public
  ]
}


# ============================================================
# DATABASE VPC ROUTES
#
# Allow access from:
#   - Public VPC (Bastion)
#   - Private EKS VPC (applications)
#
# No default internet route.
# ============================================================

resource "aws_route" "database_to_public_vpc" {
  route_table_id         = local.database_route_table_id
  destination_cidr_block = local.public_vpc_cidr                       # "10.10.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.database,
    aws_ec2_transit_gateway_vpc_attachment.public
  ]
}

resource "aws_route" "database_to_private_vpc" {
  route_table_id         = local.database_route_table_id
  destination_cidr_block = local.private_vpc_cidr                     # "10.10.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id

  depends_on = [
    aws_ec2_transit_gateway_vpc_attachment.database,
    aws_ec2_transit_gateway_vpc_attachment.private
  ]
}
