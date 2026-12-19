variable "aws_region" {
  description = "The AWS region where the resources will be created."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "The name of the project."
  type        = string
  default     = "demo-eks"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "The availability zones to use for the subnets."
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "public_subnet_cidrs" {
  description = "The CIDR blocks for the public subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "The CIDR blocks for the private subnets."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "kubernetes_version" {
  description = "The version of Kubernetes to use for the EKS cluster."
  type        = string
  default     = "1.33"
}

variable "node_instance_type" {
  description = "The instance type for the EKS worker nodes."
  type        = list(string)
  default     = ["t3.micro"]
}

variable "node_desired_size" {
  description = "The desired number of worker nodes."
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "The minimum number of worker nodes."
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "The maximum number of worker nodes."
  type        = number
  default     = 3
}