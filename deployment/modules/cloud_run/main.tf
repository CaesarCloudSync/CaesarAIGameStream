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

        # Mount secret
        volume_mounts {
          name       = "igdb-client-id-key"
          mount_path = "/secrets/igdb-client-id-key"
        }

        # Tell the game_stream_app where credentials are
        env {
          name  = "IGDB_CLIENT_ID"
          value = "/secrets/igdb-client-id-key/latest"
        }


        # Mount secret
        volume_mounts {
          name       = "igdb-secret-id-key"
          mount_path = "/secrets/igdb-secret-id-key"
        }

        # Tell the game_stream_app where credentials are
        env {
          name  = "IGDB_CLIENT_SECRET"
          value = "/secrets/igdb-secret-id-key/latest"
        }
      }

      volumes {
        name = "igdb-client-id-key"
        secret {
          secret_name = var.igdb_client_id 
          items {
            key  = "latest"
            path = "latest"
          }
        }
      }
      volumes {
        name = "igdb-secret-id-key"
        secret {
          secret_name = var.igdb_secret_id
          items {
            key  = "latest"
            path = "latest"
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
