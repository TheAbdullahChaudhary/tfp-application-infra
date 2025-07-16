variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "tfp-eks-cluster"
}

variable "node_group_name" {
  description = "EKS node group name"
  type        = string
  default     = "tfp-eks-node-group"
}

variable "instance_type" {
  description = "EC2 instance type for worker nodes"
  type        = string
  default     = "t2.medium"
}

variable "min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "node_instance_name_prefix" {
  description = "Prefix for EC2 instance Name tag in the node group (used with custom launch template)"
  type        = string
  default     = "tfp-eks"
}

