variable "region" {
  description = "The AWS region to deploy to"
  default     = "eu-north-1"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  default     = "10.0.0.0/16"
}



variable "project_name" {
  description = "Name tag prefix for resources"
  default     = "My-Time-App"
}