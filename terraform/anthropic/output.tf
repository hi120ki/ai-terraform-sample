output "organization_id" {
  description = "Anthropic organization UUID."
  value       = var.organization_id
}

output "workspace_id" {
  description = "ID of the gcp-inference Anthropic workspace."
  value       = anthropic_workspace.gcp_inference.id
}

output "service_account_id" {
  description = "ID of the gcp-inference Anthropic service account."
  value       = anthropic_service_account.gcp_inference.id
}

output "federation_issuer_id" {
  description = "ID of the Google Cloud federation issuer."
  value       = anthropic_federation_issuer.gcp.id
}

output "federation_rule_id" {
  description = "ID of the gcp-inference federation rule."
  value       = anthropic_federation_rule.gcp_inference.id
}
