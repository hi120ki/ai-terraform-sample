resource "openai_workload_identity_federation_rule" "gcp_inference" {
  name                          = "gcp-inference"
  project_id                    = openai_project.gcp_inference.project_id
  service_account_id            = openai_project_service_account.gcp_inference.service_account_id
  workload_identity_provider_id = openai_workload_identity_provider.google.workload_identity_provider_id
  enabled                       = true

  # Same Google service account as terraform/anthropic. Its numeric ID survives renames.
  attribute_matchers = {
    sub   = var.gcp_inference_service_account_unique_id
    email = var.gcp_inference_service_account_email
  }

  permissions = {
    type   = "restricted"
    scopes = openai_project_role.inference.permissions
  }
}
