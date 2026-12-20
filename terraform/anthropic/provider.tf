terraform {
  required_version = "~> 1.17"

  backend "gcs" {
    bucket = "example-project-tfstate"
    prefix = "terraform/anthropic"
  }

  required_providers {
    anthropic = {
      source  = "anthropics/anthropic"
      version = "~> 0.3"
    }
  }
}

provider "anthropic" {
  organization_id = var.organization_id
}
