output "openai_identity_provider_id" {
  value = openai_workload_identity_provider.google.workload_identity_provider_id
}

output "openai_service_account_id" {
  value = openai_project_service_account.gcp_inference.service_account_id
}
