locals {
  github_workflows = "${var.github_repository}/.github/workflows"
  github_main_ref  = "refs/heads/main"
}

resource "google_iam_workload_identity_pool_provider" "github_actions" {
  project                            = var.project_number
  display_name                       = "GitHub Actions"
  description                        = "GitHub Actions workload identity pool provider"
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-actions"

  # Check the caller and the reusable workflow together. A PR's caller ref varies
  # by PR number, while the privileged job must always come from protected main.
  attribute_condition = <<-CEL
    assertion.repository_owner_id == '${var.github_repository_owner_id}' &&
    assertion.repository_owner == '${var.github_repository_owner}' &&
    assertion.repository_id == '${var.github_repository_id}' &&
    assertion.repository == '${var.github_repository}' &&
    has(assertion.job_workflow_ref) && (
      (
        assertion.event_name == 'pull_request' &&
        assertion.base_ref == 'main' &&
        assertion.ref.matches('^refs/pull/[0-9]+/merge$') &&
        assertion.workflow_ref == '${local.github_workflows}/plan.yaml@' + assertion.ref &&
        assertion.job_workflow_ref == '${local.github_workflows}/workflow_call_plan.yaml@${local.github_main_ref}'
      ) || (
        assertion.event_name == 'push' &&
        assertion.ref == '${local.github_main_ref}' &&
        assertion.workflow_ref == '${local.github_workflows}/apply.yaml@${local.github_main_ref}' &&
        assertion.job_workflow_ref == '${local.github_workflows}/workflow_call_apply.yaml@${local.github_main_ref}'
      )
    )
  CEL

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }

  attribute_mapping = {
    "google.subject"             = "assertion.repository_id + ':' + assertion.run_id"
    "attribute.repository_event" = "assertion.repository_id + ':' + assertion.event_name"
  }
}
