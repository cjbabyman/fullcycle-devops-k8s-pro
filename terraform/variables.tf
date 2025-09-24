variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "eu-central-1"
}

variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
  default     = "fullcycle-eks"
}

variable "vpc_id" {
  type        = string
  description = "Existing VPC ID"
}

variable "subnets" {
  type        = list(string)
  description = "Subnets to use for worker nodes"
}
