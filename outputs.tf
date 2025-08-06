output "cluster_id" {
  description = "EKS Cluster ID"
  value       = module.eks.cluster_id
}

output "cluster_endpoint" {
  description = "EKS Cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "node_group_role_arn" {
  description = "EKS Node Group IAM Role ARN"
  value       = module.eks.node_group_role_arn
}

output "node_security_group_id" {
  description = "Security group ID for EKS nodes"
  value       = module.eks.node_security_group_id
}

output "agent_node_group_role_arn" {
  description = "EKS Agent Node Group IAM Role ARN"
  value       = module.eks_agent_node_group.agent_node_group_role_arn
} 