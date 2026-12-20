resource "openai_workload_identity_provider" "google" {
  name     = "gcp-inference"
  issuer   = "https://accounts.google.com"
  audience = "https://api.openai.com/v1"
  enabled  = true

  verification = {
    type = "discovery"
  }
}
