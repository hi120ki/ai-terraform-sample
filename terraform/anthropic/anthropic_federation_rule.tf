resource "anthropic_federation_rule" "gcp_inference" {
  deletion_protection    = true
  name                   = "gcp-inference"
  description            = "Allow Google Cloud SA inference to call Claude API for inference via WIF."
  issuer_id              = anthropic_federation_issuer.gcp.id
  oauth_scope            = "workspace:inference"
  token_lifetime_seconds = 600
  workspace_id           = anthropic_workspace.gcp_inference.id

  match = {
    audience = "https://api.anthropic.com"
    claims = {
      sub   = var.gcp_inference_service_account_unique_id
      email = var.gcp_inference_service_account_email
    }
  }

  target = {
    service_account = {
      service_account_id = anthropic_service_account.gcp_inference.id
    }
  }
}
