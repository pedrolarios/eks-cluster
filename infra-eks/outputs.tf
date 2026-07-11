output "environment" {
  description = "Current environment name."
  value       = var.environment
}

output "region" {
  description = "AWS region configured for the deployment."
  value       = var.region
}

output "common_tags" {
  description = "Common tags applied to resources."
  value       = local.common_tags
}

output "eks_cluster_name" {
  description = "Name of the created EKS cluster."
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS cluster API endpoint."
  value       = module.eks.cluster_endpoint
}
