
variable "aws_region" {
  description = "AWS region for deploying the network"
  type        = string
  default     = "us-west-2"
}

variable "project_name" {
  description = "Name used to identify project resources"
  type        = string
  default     = "terraform-network"
}


variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the two private subnets"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}


variable "ami_id" {
  type    = string
  default = "ami-0fd83bac0b1385118"
}