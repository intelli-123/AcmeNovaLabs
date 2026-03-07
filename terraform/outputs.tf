output "cloud_run_url" {
  description = "Public URL of the deployed Cloud Run service"
  value       = module.compute.service_url
}

output "service_account_email" {
  description = "Email of the Cloud Run service account"
  value       = module.iam.service_account_email
}
