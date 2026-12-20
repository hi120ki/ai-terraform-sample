locals {
  github_principal = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github.name}/attribute.repository_event/${var.github_repository_id}"

  plan_accounts = {
    backend   = google_service_account.terraform_backend_plan
    anthropic = google_service_account.terraform_anthropic_plan
    openai    = google_service_account.terraform_openai_plan
  }
  apply_accounts = {
    backend   = google_service_account.terraform_backend_apply
    anthropic = google_service_account.terraform_anthropic_apply
    openai    = google_service_account.terraform_openai_apply
  }
}

resource "google_service_account_iam_member" "plan_wif" {
  for_each = local.plan_accounts

  service_account_id = each.value.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "${local.github_principal}:pull_request"
}

resource "google_service_account_iam_member" "apply_wif" {
  for_each = local.apply_accounts

  service_account_id = each.value.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "${local.github_principal}:push"
}

resource "google_service_account_iam_member" "inference_impersonator" {
  service_account_id = google_service_account.inference.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = "user:${var.inference_impersonator_email}"
}
