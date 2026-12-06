variable "project_name" {
  description = "Name used for tagging and resource naming"
  type        = string
  default     = "astro-site"
}

variable "aws_region" {
  description = "Primary AWS region"
  type        = string
  default     = "ap-south-1"
}