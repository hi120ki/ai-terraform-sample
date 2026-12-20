package main

import (
	"context"
	"fmt"
	"log"
	"strings"

	"github.com/hi120ki/ai-terraform-sample/sample/internal/sampleapp"
	"github.com/openai/openai-go/v3"
	"github.com/openai/openai-go/v3/auth"
	"github.com/openai/openai-go/v3/option"
)

type config struct {
	ProviderID string `envconfig:"OPENAI_IDENTITY_PROVIDER_ID" required:"true"`
	AccountID  string `envconfig:"OPENAI_SERVICE_ACCOUNT_ID" required:"true"`
	GoogleSA   string `envconfig:"GCP_IMPERSONATE_SERVICE_ACCOUNT" required:"true"`
	Model      string `envconfig:"OPENAI_MODEL" default:"gpt-4.1-mini"`
	Prompt     string `envconfig:"PROMPT" default:"Hello from Google Cloud via OpenAI WIF! Reply in one short sentence."`
}

type googleProvider struct {
	email string
}

func (googleProvider) TokenType() auth.SubjectTokenType {
	return auth.SubjectTokenTypeID
}

func (p googleProvider) GetToken(ctx context.Context, _ auth.HTTPDoer) (string, error) {
	return sampleapp.ImpersonatedIDToken(ctx, p.email, "https://api.openai.com/v1")
}

func main() {
	var cfg config
	if err := sampleapp.LoadConfig(&cfg); err != nil {
		log.Fatal(err)
	}

	client := openai.NewClient(option.WithWorkloadIdentity(auth.WorkloadIdentity{
		IdentityProviderID: cfg.ProviderID,
		ServiceAccountID:   cfg.AccountID,
		Provider:           googleProvider{email: cfg.GoogleSA},
	}))
	response, err := client.Chat.Completions.New(context.Background(), openai.ChatCompletionNewParams{
		Model:    cfg.Model,
		Messages: []openai.ChatCompletionMessageParamUnion{openai.UserMessage(cfg.Prompt)},
		Store:    openai.Bool(false),
	})
	if err != nil {
		log.Fatal(err)
	}
	if len(response.Choices) == 0 {
		log.Fatal("no choices returned")
	}
	text := strings.TrimSpace(response.Choices[0].Message.Content)
	if text == "" {
		log.Fatal("no text returned in response")
	}
	fmt.Println(text)
}
