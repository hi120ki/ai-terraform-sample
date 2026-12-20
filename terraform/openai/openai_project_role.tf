resource "openai_project_role" "inference" {
  project_id  = openai_project.gcp_inference.project_id
  role_name   = "gcp-inference"
  permissions = ["api.model.request"]
}
