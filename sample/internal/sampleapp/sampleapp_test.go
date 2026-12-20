package sampleapp

import (
	"os"
	"strings"
	"testing"
)

func TestLoadConfig(t *testing.T) {
	t.Chdir(t.TempDir())
	// Restore the original environment after godotenv sets the test variable.
	const key = "SAMPLE_TEST_ID"
	t.Setenv(key, "")
	if err := os.Unsetenv(key); err != nil {
		t.Fatal(err)
	}

	var cfg struct {
		ID    string `envconfig:"SAMPLE_TEST_ID" required:"true"`
		Model string `envconfig:"SAMPLE_TEST_MODEL"`
	}
	if err := LoadConfig(&cfg); err == nil || !strings.Contains(err.Error(), key) {
		t.Fatalf("missing required variable: got %v", err)
	}

	t.Setenv("SAMPLE_TEST_MODEL", "from-env")
	if err := os.WriteFile(".env", []byte("SAMPLE_TEST_ID=from-file\nSAMPLE_TEST_MODEL=ignored\n"), 0600); err != nil {
		t.Fatal(err)
	}
	if err := LoadConfig(&cfg); err != nil {
		t.Fatal(err)
	}
	if cfg.ID != "from-file" || cfg.Model != "from-env" {
		t.Fatalf("unexpected config: %+v", cfg)
	}
}

func TestLoadConfigWithoutFile(t *testing.T) {
	t.Chdir(t.TempDir())
	t.Setenv("SAMPLE_TEST_ID", "from-env")
	var cfg struct {
		ID string `envconfig:"SAMPLE_TEST_ID" required:"true"`
	}
	if err := LoadConfig(&cfg); err != nil || cfg.ID != "from-env" {
		t.Fatalf("config = %+v, err = %v", cfg, err)
	}
}

func TestLoadConfigInvalidFile(t *testing.T) {
	t.Chdir(t.TempDir())
	if err := os.WriteFile(".env", []byte("INVALID!KEY=value\n"), 0600); err != nil {
		t.Fatal(err)
	}
	if err := LoadConfig(&struct{}{}); err == nil || !strings.Contains(err.Error(), "load .env") {
		t.Fatalf("malformed .env: got %v", err)
	}
}
