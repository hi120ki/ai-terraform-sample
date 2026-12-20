resource "google_kms_key_ring" "tfstate" {
  name     = "tfstate"
  location = var.region
  project  = var.project_id

  depends_on = [
    google_project_service.enabled_apis["cloudkms.googleapis.com"],
  ]
}
