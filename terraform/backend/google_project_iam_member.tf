resource "google_project_iam_member" "terraform_backend_plan" {
  for_each = toset([
    "roles/cloudkms.viewer",
    "roles/iam.securityReviewer",
    "roles/iam.workloadIdentityPoolViewer",
    "roles/secretmanager.viewer",
    "roles/serviceusage.serviceUsageViewer",
  ])

  project = var.project_id
  role    = each.key
  member  = google_service_account.terraform_backend_plan.member
}

resource "google_project_iam_member" "terraform_backend_apply" {
  for_each = toset([
    "roles/cloudkms.admin",
    "roles/iam.serviceAccountAdmin",
    "roles/iam.workloadIdentityPoolAdmin",
    "roles/resourcemanager.projectIamAdmin",
    "roles/secretmanager.admin",
    "roles/serviceusage.serviceUsageAdmin",
    "roles/storage.admin",
  ])

  project = var.project_id
  role    = each.key
  member  = google_service_account.terraform_backend_apply.member
}
