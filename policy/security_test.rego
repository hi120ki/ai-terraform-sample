package main_test

import rego.v1
import data.main.deny

test_reject_unsafe_blocks if {
	every fixture in [
		{"resource": {"terraform_data": {"job": [{"provisioner": {"local-exec": [{}]}}]}}},
		{"data": {"external": {"command": [{}]}}},
		{"terraform": [{"backend": {"local": [{}]}}]},
		{"terraform": [{"backend": {"gcs": [{"bucket": "unexpected", "prefix": "terraform/backend"}]}}]},
		{"resource": {"google_service_account_key": {"key": [{}]}}},
		{"resource": {"google_project_iam_member": {"public": [{"member": "allUsers"}]}}},
		{"resource": {"google_storage_bucket_iam_binding": {"public": [{"members": ["allAuthenticatedUsers"]}]}}},
		{"resource": {"google_storage_bucket": {"tfstate": [{"force_destroy": true}]}}},
		{"resource": {"openai_project_role": {"inference": [{"permissions": ["api.project.read"]}]}}},
		{"resource": {"openai_workload_identity_federation_rule": {"gcp_inference": [{"permissions": {"type": "service_account_default"}}]}}},
		{"resource": {"anthropic_federation_rule": {"gcp_inference": [{"oauth_scope": "workspace:inference", "match": {"claims": {"sub": "*"}}}]}}},
	] {
		result := deny with input as fixture
		count(result) == 1
	}
}

test_allow_scoped_member if {
	result := deny with input as {"resource": {"google_project_iam_member": {"private": [{"member": "user:dev@example.org"}]}}}
	count(result) == 0
}
