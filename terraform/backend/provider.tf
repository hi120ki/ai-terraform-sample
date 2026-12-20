terraform {
  required_version = "~> 1.17"

  backend "gcs" {
    bucket = "example-project-tfstate"
    prefix = "terraform/backend"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
