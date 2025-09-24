output "cluster_name" {
  description = "The name of the EKS cluster"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "The endpoint for the EKS Kubernetes API server"
  value       = module.eks.cluster_endpoint
}

output "vpc_id" {
  description = "The VPC ID"
  value       = module.vpc.vpc_id
}

output "private_subnets" {
  description = "The private subnet IDs"
  value       = module.vpc.private_subnets
}

output "iam_user_arn" {
  description = "The IAM user ARN used for EKS access"
  value       = "arn:aws:iam::107346957853:user/terraform-cloud-user"
}
