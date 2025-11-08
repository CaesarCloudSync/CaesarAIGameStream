variable "project_id" {
  description = "GCP project ID"
  type        = string
  default     = "caesaraiapis"
}

variable "region" {
  description = "GCP region for Cloud Run"
  type        = string
  default     = "us-central1"
}

variable "image" {
  description = "Docker image for Cloud Run"
  type        = string
}

variable "service_name" {
  description = "Name of the Cloud Run service"
  type        = string
  default     = "blustoryappvideoconverter"
}
variable "key_file_path" {
  description = "Path to the GCP service account key file"
  type        = string
  default     = "service_account.json"
}

variable "igdb_client_id" {
  description = "Secret ID for the service account key in Secret Manager"
  type        = string
}
variable "igdb_secret_id" {
  description = "Secret ID for the service account secret in Secret Manager"
  type        = string
}
variable "igdb_client_id_data" {
  description = "IGDB Client ID data to store in Secret Manager"
  type        = string
}
variable "igdb_client_secret_data" {
  description = "IGDB Client Secret data to store in Secret Manager"
  type        = string
}