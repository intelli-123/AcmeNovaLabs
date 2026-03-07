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

# Bootstrap: GCS bucket for Terraform remote state — US multi-region
resource "google_storage_bucket" "tf_state" {
  project                     = var.project_id
  name                        = "tfstate-${var.suffix}-${var.environment}"
  location                    = "US"
  force_destroy               = false
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      num_newer_versions = 10
    }
  }
}

module "iam" {
  source      = "../../modules/iam"
  project_id  = var.project_id
  suffix      = var.suffix
  environment = var.environment
}

module "compute" {
  source                = "../../modules/compute"
  project_id            = var.project_id
  region                = var.region
  suffix                = var.suffix
  environment           = var.environment
  image                 = var.image
  service_account_email = module.iam.service_account_email
  secret_key            = var.secret_key

  depends_on = [module.iam]
}
