variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "suffix" {
  description = "Resource name suffix"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "image" {
  description = "Full container image reference"
  type        = string
}

variable "service_account_email" {
  description = "Service account email for the Cloud Run service"
  type        = string
}

variable "secret_key" {
  description = "Flask SECRET_KEY"
  type        = string
  sensitive   = true
}
