output "inference_service_account_email" {
  description = "Email address of the inference Google service account."
  value       = google_service_account.inference.email
}

output "inference_service_account_unique_id" {
  description = "Numeric unique ID of the inference Google service account for WIF claims.sub."
  value       = google_service_account.inference.unique_id
}
