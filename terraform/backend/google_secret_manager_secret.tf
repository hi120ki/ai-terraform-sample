resource "google_secret_manager_secret" "openai_admin_read_key" {
  project   = var.project_id
  secret_id = "openai-admin-read-key"

  replication {
    user_managed {
      replicas {
        location = var.region
      }
    }
  }
}

resource "google_secret_manager_secret" "openai_admin_key" {
  project   = var.project_id
  secret_id = "openai-admin-key"

  replication {
    user_managed {
      replicas {
        location = var.region
      }
    }
  }
}
