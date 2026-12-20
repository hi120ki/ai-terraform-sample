variable "project_name" {
  description = "The OpenAI project name for Google Cloud WIF inference."
  type        = string
  default     = "gcp-inference"
}

variable "gcp_inference_service_account_email" {
  description = "Email address of the Google Cloud service account allowed to exchange ID tokens for OpenAI API access."
  type        = string
  default     = "example-sa-6@example-project.iam.gserviceaccount.com"
}

variable "gcp_inference_service_account_unique_id" {
  description = "Numeric unique ID of the Google Cloud service account matched against the JWT sub claim."
  type        = string
  default     = "000000000000000000000"
}
