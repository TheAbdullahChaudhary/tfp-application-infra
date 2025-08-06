// Data sources for existing VPC and subnets

data "aws_vpc" "selected" {
  filter {
    name   = "tag:Name"
    values = ["TFP"]
  }
}

data "aws_subnet" "private_1" {
  filter {
    name   = "tag:Name"
    values = ["TFP-private-1"]
  }
}

data "aws_subnet" "private_2" {
  filter {
    name   = "tag:Name"
    values = ["TFP-private-2"]
  }
}

module "eks" {
  source = "./modules/eks"

  cluster_name    = var.cluster_name
  vpc_id          = data.aws_vpc.selected.id
  subnet_ids      = [data.aws_subnet.private_1.id, data.aws_subnet.private_2.id]
  node_group_name = var.node_group_name
  instance_type   = var.instance_type
  min_size        = var.min_size
  max_size        = var.max_size
  desired_size    = var.desired_size
  node_instance_name_prefix = var.node_instance_name_prefix
}

module "eks_agent_node_group" {
  source = "./modules/eks_agent_node_group"

  cluster_name    = var.cluster_name
  node_group_name = var.agent_node_group_name
  subnet_ids      = [data.aws_subnet.private_1.id, data.aws_subnet.private_2.id]
  desired_size    = var.agent_desired_size
  max_size        = var.agent_max_size
  min_size        = var.agent_min_size
  agent_instance_type = var.agent_instance_type
  capacity_type   = var.agent_capacity_type
  agent_node_instance_name_prefix = var.agent_node_instance_name_prefix
} 