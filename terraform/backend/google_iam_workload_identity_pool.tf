resource "google_iam_workload_identity_pool" "github" {
  project                   = var.project_number
  workload_identity_pool_id = "github"
  display_name              = "github"
  description               = "Workload Identity Pool for GitHub Actions"
}
