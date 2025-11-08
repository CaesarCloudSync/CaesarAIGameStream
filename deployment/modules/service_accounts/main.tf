
# -----------------------------------
# Create Secret Manager secret + version
# -----------------------------------

# IGDB Client ID Secret
resource "google_secret_manager_secret" "igdb_client_id_key" {
  secret_id  = var.igdb_client_id 
  replication {
     auto {}
  }
}

resource "google_secret_manager_secret_version" "igdb_client_id_version" {
  secret      = google_secret_manager_secret.igdb_client_id_key.id
  secret_data = var.igdb_client_id_data
}
resource "google_secret_manager_secret_iam_member" "igdb_client_access" {
  secret_id  = google_secret_manager_secret.igdb_client_id_key.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.game_stream_cloud_run_sa.email}"
}

# IGDB Secret ID
resource "google_secret_manager_secret" "igdb_secret_id_key" {
  secret_id = var.igdb_secret_id
  replication {
     auto {}
  }
}

resource "google_secret_manager_secret_version" "igdb_secret_id_version" {
  secret = google_secret_manager_secret.igdb_secret_id_key.id
  secret_data = var.igdb_client_secret_data
}


resource "google_secret_manager_secret_iam_member" "igdb_secret_access" {
  secret_id  = google_secret_manager_secret.igdb_secret_id_key.id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.game_stream_cloud_run_sa.email}"
}




# -----------------------------------
# Create Cloud Run service account
# -----------------------------------
resource "google_service_account" "game_stream_cloud_run_sa" {
  account_id   = "game-stream-sa"
  display_name = "Cloud Run Service Account"
}


# Optional example: Storage access
resource "google_project_iam_member" "storage_access" {
  project = var.project_id
  role    = "roles/storage.objectViewer"
  member  = "serviceAccount:${google_service_account.game_stream_cloud_run_sa.email}"
}

