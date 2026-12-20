resource "openai_project_user_role" "gcp_inference" {
  project_id = openai_project.gcp_inference.project_id
  user_id    = openai_project_service_account.gcp_inference.service_account_id
  role_id    = openai_project_role.inference.role_id
}
