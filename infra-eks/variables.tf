variable "environment" {
  description = "Environment name (dev, hom, pro)."
  type        = string
}

variable "project_name" {
  description = "Project name used in tags and naming."
  type        = string
  default     = "infra-eks"
}

variable "region" {
  description = "AWS region for the deployment."
  type        = string
  default     = "us-east-2"
}

variable "vpc_id" {
  description = "ID of the existing VPC to deploy the EKS cluster into."
  type        = string
}

variable "private_subnet_ids" {
  description = "List of existing private subnet IDs in the target VPC."
  type        = list(string)
}

variable "cluster_version" {
  description = "EKS Kubernetes version to deploy."
  type        = string
  default     = "1.36"
}

variable "tags" {
  description = "Additional tags to apply to resources."
  type        = map(string)
  default     = {}
}

variable "harness_platform_api_key" {
  description = "Harness platform API key for authentication."
  type        = string
}
