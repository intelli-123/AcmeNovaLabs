terraform {
  required_version = ">= 1.7.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Note: GCS state bucket (tfstate-acmenovalabs-dev, location=US) is created
# by a gcloud pre-step in the GitHub Actions workflow to avoid bootstrap circular dependency.

module "compute" {
  source      = "../../modules/compute"
  project_id  = var.project_id
  region      = var.region
  suffix      = var.suffix
  environment = var.environment
  image       = var.image
  secret_key  = var.secret_key
}
