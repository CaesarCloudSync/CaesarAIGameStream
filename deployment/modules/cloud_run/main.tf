# -----------------------------------
# Deploy Cloud Run service
# -----------------------------------
resource "google_cloud_run_service" "game_stream_app" {
  name     = var.service_name
  project  = var.project_id
  location = var.region

  template {
    spec {
      service_account_name = var.service_account_email

      containers {
        image = var.image


        env {
            name = "IGDB_CLIENT_ID"
            value_from {
              secret_key_ref {
                name = var.igdb_client_id
                key  = "latest"
              }
            }
          }
          env {
            name = "IGDB_CLIENT_SECRET"
            value_from {
              secret_key_ref {
                name = var.igdb_secret_id
                key  = "latest"
              }
            }
          }

    }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# -----------------------------------
# Allow public access (optional)
# -----------------------------------
resource "google_cloud_run_service_iam_member" "invoker" {
  location = google_cloud_run_service.game_stream_app.location
  project  = var.project_id
  service  = google_cloud_run_service.game_stream_app.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}

# -----------------------------------
# Output service URL
# -----------------------------------
output "url" {
  value = google_cloud_run_service.game_stream_app.status[0].url
}
