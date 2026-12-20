.PHONY: all help sample-run sample-anthropic sample-openai mise-pr

all: help

help: ## Print this help message
	@awk -F ': ## ' '/^[a-zA-Z._-]+: ## / {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST) | sort

sample-run: ## Run OpenAI followed by Anthropic
	@$(MAKE) sample-openai
	@$(MAKE) sample-anthropic

sample-anthropic: ## Run Anthropic inference via Google SA impersonation
	@unset ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN; \
	mise exec -- go -C sample/anthropic run .

sample-openai: ## Run OpenAI inference via Google SA impersonation
	@unset OPENAI_API_KEY OPENAI_ADMIN_KEY; \
	mise exec -- go -C sample/openai run .

mise-pr: ## Open or refresh one PR for all pinned mise tools from a clean main checkout
	@test "$$(git branch --show-current)" = main && test -z "$$(git status --porcelain)" || { echo "Run from a clean main checkout"; exit 1; }
	mise upgrade --bump --pin --pr --pr-base main
