# AI Terraform Sample

A minimal Terraform template for AI-related infrastructure (OpenAI Platform and Anthropic Console)

Before deploying, replace the example project, bucket, account and provider IDs, and update the GitHub repository references and trust conditions for your repository. Pushes to `main` trigger the apply workflow.

## References

- https://github.com/suzuki-shunsuke/tfaction
- https://developers.openai.com/api/docs/guides/workload-identity-federation
- https://platform.claude.com/docs/en/manage-claude/workload-identity-federation

## Go inference samples

Run `mise install` at the repository root. Check both samples with `mise exec -- go -C sample vet ./...` and `mise exec -- go -C sample test ./...`. Both examples use Google Application Default Credentials with permission to impersonate the configured Google service account. Each run sends a live, billable request.

- **Anthropic** — Copy `sample/anthropic/.env.example` to `sample/anthropic/.env` and fill in the IDs from `terraform/anthropic` outputs. Run `make sample-anthropic`.
- **OpenAI** — Copy `sample/openai/.env.example` to `sample/openai/.env`. Set `OPENAI_IDENTITY_PROVIDER_ID` and `OPENAI_SERVICE_ACCOUNT_ID` from the corresponding lowercase outputs of `terraform/openai` after apply. Run `make sample-openai`.

Run `make sample-run` to call OpenAI first and then Anthropic. The sequence stops on error. Keep each `.env` local. Neither example requires a static API key.
