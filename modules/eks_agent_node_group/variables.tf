variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "node_group_name" {
  description = "EKS node group name"
  type        = string
}

variable "subnet_ids" {
  description = "List of private subnet IDs for EKS nodes"
  type        = list(string)
}

variable "desired_size" {
  description = "Desired number of worker nodes"
  type        = number
}

variable "max_size" {
  description = "Maximum number of worker nodes"
  type        = number
}

variable "min_size" {
  description = "Minimum number of worker nodes"
  type        = number
}

variable "agent_instance_type" {
  description = "EC2 instance type for agent nodes (used in launch template)"
  type        = string
  default     = "t2.medium"
}

variable "capacity_type" {
  description = "Capacity type (ON_DEMAND or SPOT)"
  type        = string
}

variable "agent_node_instance_name_prefix" {
  description = "Prefix for EC2 instance Name tag in the agent node group (used with custom launch template)"
  type        = string
  default     = "jenkins-agent"
} 