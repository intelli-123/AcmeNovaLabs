locals {
  service_name = "svc-${var.suffix}-${var.environment}"
}

resource "google_cloud_run_v2_service" "app" {
  project  = var.project_id
  location = var.region
  name     = local.service_name

  template {
    # Uses the default Compute SA — already has GCR pull access in the same project

    containers {
      image = var.image

      ports {
        container_port = 5000
      }

      env {
        name  = "PORT"
        value = "5000"
      }

      env {
        name  = "SECRET_KEY"
        value = var.secret_key
      }

      resources {
        limits = {
          cpu    = "1"
          memory = "512Mi"
        }
      }
    }
  }

  traffic {
    type    = "TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST"
    percent = 100
  }
}

# Allow unauthenticated public access
resource "google_cloud_run_v2_service_iam_member" "public_invoker" {
  project  = var.project_id
  location = var.region
  name     = google_cloud_run_v2_service.app.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}
