package main

import (
	"bytes"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
)

const generator = "github.com/oapi-codegen/oapi-codegen/v2/cmd/oapi-codegen@v2.8.0"

func main() {
	want, err := os.ReadFile("internal/api/api.gen.go")
	check(err)
	temporaryDirectory, err := os.MkdirTemp("", "mock-api-generated-")
	check(err)
	defer os.RemoveAll(temporaryDirectory)
	output := filepath.Join(temporaryDirectory, "api.gen.go")
	configuration := fmt.Sprintf(`package: api
output: %s
generate:
  models: true
  chi-server: true
  strict-server: true
  embedded-spec: true
output-options:
  skip-prune: true
`, strconv.Quote(output))
	configPath := filepath.Join(temporaryDirectory, "oapi-codegen.yaml")
	check(os.WriteFile(configPath, []byte(configuration), 0o600))
	command := exec.Command("go", "run", generator, "--config", configPath, "../../openapi/openapi.yaml")
	command.Stdout = os.Stdout
	command.Stderr = os.Stderr
	check(command.Run())
	got, err := os.ReadFile(output)
	check(err)
	if !bytes.Equal(want, got) {
		fmt.Fprintln(os.Stderr, "generated API is stale; run: mise run api:mock:generate")
		os.Exit(1)
	}
}

func check(err error) {
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}
