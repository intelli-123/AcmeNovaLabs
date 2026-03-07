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
  description = "Resource name suffix (typically repo slug)"
  type        = string
  default     = "acmenovalabs"
}

variable "environment" {
  description = "Deployment environment (dev / staging / prod)"
  type        = string
}

variable "image" {
  description = "Full container image reference (e.g. gcr.io/PROJECT/IMAGE:TAG)"
  type        = string
}

variable "secret_key" {
  description = "Flask SECRET_KEY value"
  type        = string
  sensitive   = true
  default     = "change-me-in-production"
}
