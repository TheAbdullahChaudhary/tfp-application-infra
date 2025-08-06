resource "aws_iam_role" "agent_node_group" {
  name = "${var.cluster_name}-agent-node-group-role"
  assume_role_policy = data.aws_iam_policy_document.agent_node_assume_role_policy.json
}

data "aws_iam_policy_document" "agent_node_assume_role_policy" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_launch_template" "agent_node_group" {
  name_prefix   = var.agent_node_instance_name_prefix != "" ? var.agent_node_instance_name_prefix : null
  image_id      = null # Let EKS pick the AMI
  instance_type = var.agent_instance_type

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.agent_node_instance_name_prefix}-node"
    }
  }
}

resource "aws_iam_role_policy_attachment" "AmazonEKSWorkerNodePolicy" {
  role       = aws_iam_role.agent_node_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}
resource "aws_iam_role_policy_attachment" "AmazonEKS_CNI_Policy" {
  role       = aws_iam_role.agent_node_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}
resource "aws_iam_role_policy_attachment" "AmazonEC2ContainerRegistryReadOnly" {
  role       = aws_iam_role.agent_node_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}
# Add any custom ECR, ALB, or EBS policies here as needed

resource "aws_eks_node_group" "agent" {
  cluster_name    = var.cluster_name
  node_group_name = var.node_group_name
  node_role_arn   = aws_iam_role.agent_node_group.arn
  subnet_ids      = var.subnet_ids

  scaling_config {
    desired_size = var.desired_size
    max_size     = var.max_size
    min_size     = var.min_size
  }

  capacity_type  = var.capacity_type

  labels = {
    dedicated   = "jenkins"
    jenkinsType = "agent"
  }

  taint {
    key    = "dedicated"
    value  = "jenkins"
    effect = "NO_SCHEDULE"
  }
  taint {
    key    = "jenkinsType"
    value  = "agent"
    effect = "NO_SCHEDULE"
  }

  launch_template {
    id      = aws_launch_template.agent_node_group.id
    version = "$Latest"
  }
} 