# ==========================================================
# VPC SUBNET ROUTE TABLES -> TRANSIT GATEWAY ROUTES
# ==========================================================
#
# Architecture:
#
# Public VPC   : 10.10.0.0/16
# Private VPC  : 10.20.0.0/16
# Database VPC : 10.30.0.0/16
#
# ==========================================================


# ----------------------------------------------------------
# 1. PUBLIC / EGRESS VPC ROUTES
# ----------------------------------------------------------
# PUBLIC VPC -> PRIVATE VPC
resource "aws_route" "public_to_private" {
  route_table_id         = module.public_vpc.public_route_table_id
  destination_cidr_block = "10.20.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id
}

# PUBLIC VPC -> DATABASE VPC
resource "aws_route" "public_to_database" {
  route_table_id         = module.public_vpc.public_route_table_id
  destination_cidr_block = "10.30.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id
}

# ----------------------------------------------------------
# 3. EKS PRIVATE VPC -> TRANSIT GATEWAY
# ----------------------------------------------------------
#
# EKS workloads -> Internet through centralized NAT instance
# EKS workloads -> Database VPC
# EKS workloads -> Public VPC
#
# The default route covers all these destinations.
# TGW decides which attachment receives the traffic.
#
# ----------------------------------------------------------
resource "aws_route" "private_to_tgw" {
  route_table_id         = module.eks_private_vpc.private_route_table_id
  destination_cidr_block = "0.0.0.0/0"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id
}


# ----------------------------------------------------------
# DATABASE VPC ROUTES
# ----------------------------------------------------------
#
# MySQL RDS -> Bastion (return traffic)
#
# ----------------------------------------------------------
resource "aws_route" "database_to_public" {
  route_table_id         = module.database_vpc.database_route_table_id
  destination_cidr_block = "10.10.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id
}

# ----------------------------------------------------------
# DATABASE VPC ROUTES
# ----------------------------------------------------------
#
# MySQL RDS -> EKS workloads (return traffic)
#
# ----------------------------------------------------------

resource "aws_route" "database_to_private" {
  route_table_id         = module.database_vpc.database_route_table_id
  destination_cidr_block = "10.20.0.0/16"
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id
}


# ==========================================================
# CENTRALIZED INTERNET EGRESS ROUTES
# ==========================================================
#
# Transit Gateway
#        |
#        v
# Public VPC TGW Attachment Subnet
#        |
#        v
# NAT Instance ENI (AZ1)
#        |
#        v
# Internet Gateway
#
# ==========================================================


# ----------------------------------------------------------
# 6. PUBLIC VPC TGW SUBNET -> NAT INSTANCE
# ----------------------------------------------------------
#
# Internet-bound traffic arriving from EKS Private VPC
# must be forwarded to the NAT instance.
#
# These are the route tables associated with the
# PUBLIC VPC TGW ATTACHMENT SUBNETS.
#
# ----------------------------------------------------------

resource "aws_route" "public_tgw_subnets_to_nat" {

  for_each = var.public_tgw_subnet_route_table_ids

  route_table_id         = each.value
  destination_cidr_block = "0.0.0.0/0"
  network_interface_id   = module.nat_instance.primary_network_interface_id

}
