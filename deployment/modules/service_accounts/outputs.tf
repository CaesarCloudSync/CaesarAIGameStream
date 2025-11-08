# -----------------------------------
# Outputs
# -----------------------------------
output "game_stream_cloud_run_sa_email" {
  value = google_service_account.game_stream_cloud_run_sa.email
}

output "igdb_client_id" {
  value = google_secret_manager_secret.igdb_client_id_key.secret_id
}

output "igdb_secret_id" {
  value = google_secret_manager_secret.igdb_secret_id_key.secret_id
}