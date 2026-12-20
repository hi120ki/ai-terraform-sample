resource "anthropic_workspace_service_account" "gcp_inference" {
  workspace_id       = anthropic_workspace.gcp_inference.id
  service_account_id = anthropic_service_account.gcp_inference.id
  workspace_role     = "workspace_developer"
}
