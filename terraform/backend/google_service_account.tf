resource "google_service_account" "terraform_backend_plan" {
  project      = var.project_id
  account_id   = "example-sa-0"
  display_name = "Terraform Backend Plan"
  description  = "Read-only service account for terraform/backend pull_request plan via GitHub WIF"
}

resource "google_service_account" "terraform_backend_apply" {
  project      = var.project_id
  account_id   = "example-sa-1"
  display_name = "Terraform Backend Apply"
  description  = "Privileged service account for terraform/backend main push apply via GitHub WIF"
}

resource "google_service_account" "terraform_anthropic_plan" {
  project      = var.project_id
  account_id   = "example-sa-2"
  display_name = "Terraform Anthropic Plan"
  description  = "Read-only GCS state service account for terraform/anthropic pull_request plan via GitHub WIF"
}

resource "google_service_account" "terraform_anthropic_apply" {
  project      = var.project_id
  account_id   = "example-sa-3"
  display_name = "Terraform Anthropic Apply"
  description  = "GCS state read/write service account for terraform/anthropic main push apply via GitHub WIF"
}

resource "google_service_account" "terraform_openai_plan" {
  project      = var.project_id
  account_id   = "example-sa-4"
  display_name = "Terraform OpenAI Plan"
  description  = "Read-only GCS state and read-key GSM service account for terraform/openai pull_request plan via GitHub WIF"
}

resource "google_service_account" "terraform_openai_apply" {
  project      = var.project_id
  account_id   = "example-sa-5"
  display_name = "Terraform OpenAI Apply"
  description  = "GCS state and admin-key GSM service account for terraform/openai main push apply via GitHub WIF"
}

resource "google_service_account" "inference" {
  project      = var.project_id
  account_id   = "example-sa-6"
  display_name = "AI inference"
  description  = "Google Cloud workload identity for Anthropic and OpenAI inference."
}
