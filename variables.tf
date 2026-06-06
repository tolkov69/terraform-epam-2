variable "ssh_key" {
  description = "Provides custom public SSH key"
  type        = string
  sensitive   = true
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "epam-tf-lab"
}

variable "project_id" {
  description = "Project ID for tagging"
  type        = string
  default     = "cmtr-n4gamer9"
}