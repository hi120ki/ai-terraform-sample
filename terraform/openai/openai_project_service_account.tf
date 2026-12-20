resource "openai_project_service_account" "gcp_inference" {
  project_id = openai_project.gcp_inference.project_id
  name       = "gcp-inference"
}
