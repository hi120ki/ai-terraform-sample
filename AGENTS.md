# Repository guidelines

## What depends on what

- Each directory under `terraform/` has its own GCS state prefix, provider lock and `tfaction.yaml`. Update README.md when setup steps, policy paths, outputs or sample commands change.
- `backend` manages state storage, KMS, GitHub WIF, IAM, OpenAI secret definitions and the Google inference service account. Keep secret values out of Terraform and state.
- `anthropic` creates a workspace and `openai` creates a project. Both restrict inference to the backend account's email and numeric ID (`sub`). Update both roots' `variable.tf` when those outputs change.
- The Go commands share `sample/go.mod` and `sample/internal/sampleapp`. Keep each provider's audience aligned with its Terraform rule or identity provider. Keep `.env` local. All `make sample-*` commands send billable requests.

## Changes and review

- Follow `.editorconfig` and `gofmt`. Group resources by type in matching files. Use `provider.tf`, `variable.tf` and `output.tf` per root.
- Use Conventional Commits. List affected roots, expected changes and checks in the PR. Review each plan for replacements, deletions and permission changes. Pushes to `main` trigger apply.
- Separate Terraform changes from workflows, local actions, tool configuration, policies and tfaction settings. The reusable jobs reject mixed changes before authentication.
- Keep credentialed jobs on protected `main`. Land new reusable workflows there before referencing them. Verify caller (`workflow_ref`), callee (`job_workflow_ref`), repository and owner IDs, event and ref together. Reject forks and unrelated callers. Review PR-controlled code, locks, tools and actions separately.
- Keep Google Cloud and Anthropic trust conditions in sync with the workflows. Preserve separate plan and apply identities in `tfaction-root.yaml`. Anthropic uses GitHub OIDC. OpenAI uses separate Secret Manager keys.

## Local checks

Run `mise install` at the repository root. Prefix the following commands with `mise exec --` except for `gh`.

- Run `prek run --all-files` and review automatic edits.
- Run `terraform fmt -check -recursive terraform` and `terraform -chdir=terraform/<root> validate` for each initialized root. CI also runs TFLint and Trivy.
- For `policy/`, run `conftest verify` and `conftest test terraform/*/*.tf`. Provisioners and external data sources are prohibited.
- For Go, run `go -C sample vet ./...` and `go -C sample test ./...`. Put tests beside the code.
- For workflows, run `gh actions-lock --verify-local`, `actionlint`, `ghalint run` and `zizmor --offline .github`.
