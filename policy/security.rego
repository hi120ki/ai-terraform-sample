package main

import rego.v1

# Conftest parses each HCL resource name into an array of blocks.
deny contains msg if {
	some kind, name
	block := input.resource[kind][name][_]
	_ := block.provisioner
	msg := sprintf("Remove provisioners from %s.%s", [kind, name])
}

deny contains msg if {
	some name
	_ := input.data.external[name]
	msg := sprintf("Remove data.external.%s", [name])
}

deny contains "Use the approved GCS state bucket and a known root prefix" if {
	some config in input.terraform
	some kind, blocks in config.backend
	some block in blocks
	not approved_backend(kind, block)
}

approved_backend(kind, block) if {
	kind == "gcs"
	block.bucket == "example-project-tfstate"
	block.prefix in {"terraform/backend", "terraform/anthropic", "terraform/openai"}
}

deny contains "Use workload identity instead of Google service account keys" if {
	_ := input.resource.google_service_account_key
}

deny contains msg if {
	some kind, name
	contains(kind, "_iam_")
	block := input.resource[kind][name][_]
	principals := array.concat([object.get(block, "member", "")], object.get(block, "members", []))
	some principal in principals
	principal in {"allUsers", "allAuthenticatedUsers"}
	msg := sprintf("Remove public IAM access from %s.%s", [kind, name])
}

deny contains "Keep state storage private, versioned and protected against deletion" if {
	some bucket in input.resource.google_storage_bucket.tfstate
	not protected_state(bucket)
}

protected_state(bucket) if {
	bucket.uniform_bucket_level_access == true
	bucket.public_access_prevention == "enforced"
	bucket.force_destroy == false
	bucket.versioning[0].enabled == true
	bucket.lifecycle[0].prevent_destroy == true
}

deny contains "Restrict the inference role to model requests" if {
	some role in input.resource.openai_project_role.inference
	object.get(role, "permissions", []) != ["api.model.request"]
}

deny contains "Restrict OpenAI federation to the inference role and Google identity" if {
	some rule in input.resource.openai_workload_identity_federation_rule.gcp_inference
	not restricted_openai(rule)
}

restricted_openai(rule) if {
	rule.permissions.type == "restricted"
	rule.permissions.scopes == "${openai_project_role.inference.permissions}"
	inference_claims(rule.attribute_matchers)
}

deny contains "Restrict Anthropic federation to inference and the Google identity" if {
	some rule in input.resource.anthropic_federation_rule.gcp_inference
	not restricted_anthropic(rule)
}

restricted_anthropic(rule) if {
	rule.oauth_scope == "workspace:inference"
	rule.match.audience == "https://api.anthropic.com"
	inference_claims(rule.match.claims)
}

inference_claims(claims) if {
	claims.sub == "${var.gcp_inference_service_account_unique_id}"
	claims.email == "${var.gcp_inference_service_account_email}"
}
