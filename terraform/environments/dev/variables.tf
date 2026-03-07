variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "suffix" {
  description = "Resource name suffix"
  type        = string
  default     = "acmenovalabs"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "image" {
  description = "Full container image reference"
  type        = string
}

variable "secret_key" {
  description = "Flask SECRET_KEY"
  type        = string
  sensitive   = true
  default     = "dev-secret-key-replace-me"
}
