// Package sampleapp handles configuration and Google impersonation for both samples.
package sampleapp

import (
	"context"
	"errors"
	"fmt"
	"os"

	"github.com/joho/godotenv"
	"github.com/kelseyhightower/envconfig"
	"google.golang.org/api/impersonate"
)

func LoadConfig(cfg any) error {
	if err := godotenv.Load(); err != nil && !errors.Is(err, os.ErrNotExist) {
		return fmt.Errorf("load .env: %w", err)
	}
	if err := envconfig.Process("", cfg); err != nil {
		return fmt.Errorf("load config from environment: %w", err)
	}
	return nil
}

func ImpersonatedIDToken(ctx context.Context, email, audience string) (string, error) {
	source, err := impersonate.IDTokenSource(ctx, impersonate.IDTokenConfig{
		TargetPrincipal: email,
		Audience:        audience,
		IncludeEmail:    true,
	})
	if err != nil {
		return "", fmt.Errorf("create impersonated ID token source for %s: %w", email, err)
	}
	token, err := source.Token()
	if err != nil {
		return "", fmt.Errorf("fetch impersonated ID token for %s: %w", email, err)
	}
	return token.AccessToken, nil
}
