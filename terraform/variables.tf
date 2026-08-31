variable "aws_region" {
  description = "AWS region used for the portfolio infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name used to identify project resources"
  type        = string
  default     = "aws-cloud-architecture"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "portfolio"
}

variable "db_username" {
  description = "PostgreSQL master username"
  type        = string
  default     = "cloudadmin"
}

variable "db_password" {
  description = "PostgreSQL master password"
  type        = string
  sensitive   = true
}