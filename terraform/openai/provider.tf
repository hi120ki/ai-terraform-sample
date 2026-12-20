terraform {
  required_version = "~> 1.17"

  backend "gcs" {
    bucket = "example-project-tfstate"
    prefix = "terraform/openai"
  }

  required_providers {
    openai = {
      source  = "openai/openai"
      version = "~> 2.4"
    }
  }
}

provider "openai" {}
