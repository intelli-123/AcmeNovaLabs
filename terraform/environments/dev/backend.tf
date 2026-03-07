terraform {
  backend "gcs" {
    # Bucket is created by google_storage_bucket.tf_state (location = "US")
    # Run `terraform apply` once with a local backend to bootstrap, then migrate.
    bucket = "tfstate-acmenovalabs-dev"
    prefix = "terraform/state"
  }
}
