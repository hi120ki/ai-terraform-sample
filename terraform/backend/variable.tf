variable "region" {
  description = "The region in which the resources will be created."
  type        = string
  default     = "asia-northeast1"
}

variable "project_id" {
  description = "The project ID in which the resources will be created."
  type        = string
  default     = "example-project"
}

variable "project_number" {
  description = "The project number in which the resources will be created."
  type        = string
  default     = "00000000000"
}

variable "github_repository" {
  description = "The GitHub repository in owner/name format."
  type        = string
  default     = "hi120ki/ai-terraform-sample"
}

variable "github_repository_id" {
  description = "The numeric GitHub repository ID."
  type        = string
  default     = "0000000000"
}

variable "github_repository_owner" {
  description = "The GitHub repository owner login."
  type        = string
  default     = "hi120ki"
}

variable "github_repository_owner_id" {
  description = "The numeric GitHub repository owner ID."
  type        = string
  default     = "00000000"
}

variable "inference_impersonator_email" {
  description = "Google user email allowed to impersonate the inference service account locally."
  type        = string
  default     = "user@example.org"
}

variable "enabled_apis" {
  description = "The list of APIs to enable."
  type        = list(string)
  default = [
    "cloudkms.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "iam.googleapis.com",
    "iamcredentials.googleapis.com",
    "secretmanager.googleapis.com",
    "serviceusage.googleapis.com",
    "storage.googleapis.com",
    "sts.googleapis.com",
  ]
}
