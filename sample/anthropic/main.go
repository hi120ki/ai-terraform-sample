package main

import (
	"context"
	"fmt"
	"log"
	"strings"

	"github.com/anthropics/anthropic-sdk-go/v2"
	"github.com/anthropics/anthropic-sdk-go/v2/option"
	"github.com/hi120ki/ai-terraform-sample/sample/internal/sampleapp"
	"google.golang.org/api/idtoken"
)

const anthropicAudience = "https://api.anthropic.com"

type config struct {
	AnthropicOrganizationID string `envconfig:"ANTHROPIC_ORGANIZATION_ID" required:"true"`
	AnthropicFederationRule string `envconfig:"ANTHROPIC_FEDERATION_RULE_ID" required:"true"`
	AnthropicServiceAccount string `envconfig:"ANTHROPIC_SERVICE_ACCOUNT_ID"`
	AnthropicWorkspaceID    string `envconfig:"ANTHROPIC_WORKSPACE_ID"`
	AnthropicModel          string `envconfig:"ANTHROPIC_MODEL"`
	GCPImpersonateSA        string `envconfig:"GCP_IMPERSONATE_SERVICE_ACCOUNT"`
	Prompt                  string `envconfig:"PROMPT" default:"Hello from Google Cloud Service Account via Anthropic WIF! Reply in one short sentence."`
}

func main() {
	ctx := context.Background()

	var cfg config
	if err := sampleapp.LoadConfig(&cfg); err != nil {
		log.Fatal(err)
	}
	if cfg.AnthropicModel == "" {
		cfg.AnthropicModel = string(anthropic.ModelClaudeHaiku4_5)
	}

	googleIDToken := func(ctx context.Context) (string, error) {
		if cfg.GCPImpersonateSA != "" {
			return sampleapp.ImpersonatedIDToken(ctx, cfg.GCPImpersonateSA, anthropicAudience)
		}

		ts, err := idtoken.NewTokenSource(ctx, anthropicAudience)
		if err != nil {
			return "", fmt.Errorf("create metadata ID token source: %w", err)
		}
		tok, err := ts.Token()
		if err != nil {
			return "", fmt.Errorf("fetch metadata ID token: %w", err)
		}
		return tok.AccessToken, nil
	}

	client := anthropic.NewClient(
		option.WithFederationTokenProvider(googleIDToken, option.FederationOptions{
			FederationRuleID: cfg.AnthropicFederationRule,
			OrganizationID:   cfg.AnthropicOrganizationID,
			ServiceAccountID: cfg.AnthropicServiceAccount,
			WorkspaceID:      cfg.AnthropicWorkspaceID,
		}),
	)

	message, err := client.Messages.New(ctx, anthropic.MessageNewParams{
		Model:     anthropic.Model(cfg.AnthropicModel),
		MaxTokens: 256,
		Messages: []anthropic.MessageParam{
			anthropic.NewUserMessage(anthropic.NewTextBlock(cfg.Prompt)),
		},
	})
	if err != nil {
		log.Fatalf("Messages.New failed: %v", err)
	}

	for _, block := range message.Content {
		if textBlock, ok := block.AsAny().(anthropic.TextBlock); ok {
			fmt.Println(strings.TrimSpace(textBlock.Text))
			return
		}
	}
	log.Fatal("no text block returned in response")
}
