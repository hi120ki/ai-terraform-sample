resource "anthropic_service_account" "gcp_inference" {
  deletion_protection = true
  name                = "gcp-inference"
  description         = "Service account for Google Cloud SA inference via Anthropic WIF."

  lifecycle {
    create_before_destroy = true
  }
}
