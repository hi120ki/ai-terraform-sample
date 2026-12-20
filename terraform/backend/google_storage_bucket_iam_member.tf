locals {
  state_objects = "projects/_/buckets/${google_storage_bucket.tfstate.name}/objects/terraform"

  # Backend apply already has roles/storage.admin on the project.
  state_apply_accounts = {
    for root, account in local.apply_accounts : root => account if root != "backend"
  }
}

resource "google_storage_bucket_iam_member" "plan_bucket_reader" {
  for_each = local.plan_accounts

  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.legacyBucketReader"
  member = each.value.member
}

resource "google_storage_bucket_iam_member" "plan_state_viewer" {
  for_each = local.plan_accounts

  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.objectViewer"
  member = each.value.member

  condition {
    title       = "terraform_${each.key}_state_read_only"
    description = "Allow reading only terraform/${each.key} state objects"
    expression  = "resource.name.startsWith(\"${local.state_objects}/${each.key}/\")"
  }
}

resource "google_storage_bucket_iam_member" "plan_state_lock" {
  for_each = local.plan_accounts

  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.objectUser"
  member = each.value.member

  condition {
    title       = "terraform_${each.key}_lock_only"
    description = "Allow creating and deleting only the terraform/${each.key} lock object"
    expression  = "resource.name == \"${local.state_objects}/${each.key}/default.tflock\""
  }
}

resource "google_storage_bucket_iam_member" "apply_bucket_reader" {
  for_each = local.state_apply_accounts

  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.legacyBucketReader"
  member = each.value.member
}

resource "google_storage_bucket_iam_member" "apply_state_user" {
  for_each = local.state_apply_accounts

  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.objectUser"
  member = each.value.member

  condition {
    title       = "terraform_${each.key}_state_read_write"
    description = "Allow reading and writing only terraform/${each.key} state objects"
    expression  = "resource.name.startsWith(\"${local.state_objects}/${each.key}/\")"
  }
}
