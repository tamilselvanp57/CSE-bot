output "cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.cse_bot.name
}

output "cluster_endpoint" {
  description = "EKS Kubernetes API endpoint"
  value       = aws_eks_cluster.cse_bot.endpoint
}

output "cluster_arn" {
  description = "EKS cluster ARN"
  value       = aws_eks_cluster.cse_bot.arn
}

output "node_group_name" {
  description = "EKS managed node group name"
  value       = aws_eks_node_group.cse_bot_nodes.node_group_name
}

output "node_role_arn" {
  description = "Worker node IAM role ARN"
  value       = aws_iam_role.eks_node.arn
}
