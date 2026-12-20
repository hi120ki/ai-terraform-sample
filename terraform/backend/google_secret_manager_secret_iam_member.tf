resource "google_secret_manager_secret_iam_member" "terraform_openai_plan_read_key" {
  project   = var.project_id
  secret_id = google_secret_manager_secret.openai_admin_read_key.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = google_service_account.terraform_openai_plan.member
}

resource "google_secret_manager_secret_iam_member" "terraform_openai_apply_key" {
  project   = var.project_id
  secret_id = google_secret_manager_secret.openai_admin_key.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = google_service_account.terraform_openai_apply.member
}
