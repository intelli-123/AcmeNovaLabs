output "cloud_run_url" {
  description = "Public URL of the deployed Cloud Run service"
  value       = module.compute.service_url
}
