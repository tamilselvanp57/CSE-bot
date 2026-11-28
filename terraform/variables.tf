variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "cse-bot-eks"
}

variable "vpc_id" {
  description = "Existing AWS VPC ID"
  type        = string
}

variable "subnet_ids" {
  description = "Existing subnet IDs for EKS"
  type        = list(string)
}

variable "node_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = "t3.medium"
}

variable "desired_nodes" {
  type    = number
  default = 1
}

variable "min_nodes" {
  type    = number
  default = 1
}

variable "max_nodes" {
  type    = number
  default = 1
}

variable "cluster_endpoint_public_access_cidrs" {
  description = "Public IP addresses allowed to access the EKS API"
  type        = list(string)
}
