locals {
  resource_name = "${var.project}-${var.env}"

  private_vpc_id  = data.terraform_remote_state.vpc.outputs.private_vpc_id

  eks_cluster_name       = "${local.resource_name}-eks-cluster"          # roboshop-dev-eks-cluster
  eks_cluster_subnet_ids = data.terraform_remote_state.vpc.outputs.private_vpc_private_subnet_ids
  eks_node_subnet_ids    = data.terraform_remote_state.vpc.outputs.private_vpc_private_subnet_ids

  bastion_sg_id = data.terraform_remote_state.bastion.outputs.bastion_sg_id
  bastion_cidrs = var.bastion_cidrs

  node_auto_scaler_tags = {
    "k8s.io/cluster-autoscaler/enabled"                   = "true"
    "k8s.io/cluster-autoscaler/${local.eks_cluster_name}" = "owned"
  }

}
