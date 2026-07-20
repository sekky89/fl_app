package mockapi

import (
	"compress/gzip"
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
	"time"

	"example.invalid/fieldflow/mock-api/internal/api"
)

func TestLargeStep1FixtureIsDeterministic(t *testing.T) {
	response := serve(t, http.MethodGet, "/v1/workflows/inventory/step-1/items?size=large", "")
	defer response.Body.Close()
	if response.StatusCode != http.StatusOK {
		t.Fatalf("status = %d, want 200", response.StatusCode)
	}
	var page api.Step1ItemPage
	decodeJSON(t, response.Body, &page)
	if len(page.Items) != defaultLargeCount {
		t.Fatalf("item count = %d, want %d", len(page.Items), defaultLargeCount)
	}
	if page.Items[0].ItemId != "arrival-00001" || page.Items[len(page.Items)-1].ItemId != "arrival-05000" {
		t.Fatalf("unexpected fixture boundary: %q ... %q", page.Items[0].ItemId, page.Items[len(page.Items)-1].ItemId)
	}
}

func TestGzipAndDelayControls(t *testing.T) {
	started := time.Now()
	response := serve(t, http.MethodGet, "/v1/workflows/inventory/step-2/items?step1ItemId=arrival-1&gzip=on&delayMs=20", "")
	defer response.Body.Close()
	if elapsed := time.Since(started); elapsed < 15*time.Millisecond {
		t.Fatalf("elapsed = %s, expected configured delay", elapsed)
	}
	if response.Header.Get("Content-Encoding") != "gzip" {
		t.Fatalf("Content-Encoding = %q, want gzip", response.Header.Get("Content-Encoding"))
	}
	reader, err := gzip.NewReader(response.Body)
	if err != nil {
		t.Fatal(err)
	}
	defer reader.Close()
	var page api.Step2ItemPage
	decodeJSON(t, reader, &page)
	if len(page.Items) != 2 {
		t.Fatalf("item count = %d, want 2", len(page.Items))
	}
}

func TestActionFailureFixtures(t *testing.T) {
	body := `{"clientOperationId":"10000000-0000-4000-8000-000000000001","step1ItemId":"arrival-1","targets":[{"itemId":"line-1","expectedVersion":"v1"}],"inputs":[]}`
	tests := []struct {
		name       string
		errorKind  string
		statusCode int
		code       string
	}{
		{name: "pessimistic lock", errorKind: "locked", statusCode: http.StatusConflict, code: "pessimistic_lock.conflict"},
		{name: "field validation", errorKind: "validation", statusCode: http.StatusUnprocessableEntity, code: "validation.failed"},
		{name: "rate limit", errorKind: "rate_limit", statusCode: http.StatusTooManyRequests, code: "rate_limit.exceeded"},
	}
	for _, test := range tests {
		t.Run(test.name, func(t *testing.T) {
			response := serve(t, http.MethodPost, "/v1/workflows/inventory/actions/confirm?error="+test.errorKind, body)
			defer response.Body.Close()
			if response.StatusCode != test.statusCode {
				t.Fatalf("status = %d, want %d", response.StatusCode, test.statusCode)
			}
			var payload struct {
				Code string `json:"code"`
			}
			decodeJSON(t, response.Body, &payload)
			if payload.Code != test.code {
				t.Fatalf("code = %q, want %q", payload.Code, test.code)
			}
		})
	}
}

func TestAsyncActionAndOperationState(t *testing.T) {
	body := `{"clientOperationId":"10000000-0000-4000-8000-000000000001","step1ItemId":"arrival-1","targets":[],"inputs":[]}`
	accepted := serve(t, http.MethodPost, "/v1/workflows/inventory/actions/confirm?async=on", body)
	defer accepted.Body.Close()
	if accepted.StatusCode != http.StatusAccepted {
		t.Fatalf("status = %d, want 202", accepted.StatusCode)
	}
	location := accepted.Header.Get("Location")
	if location == "" {
		t.Fatal("Location header is empty")
	}
	processing := serve(t, http.MethodGet, location+"?state=processing", "")
	defer processing.Body.Close()
	var status api.OperationStatus
	decodeJSON(t, processing.Body, &status)
	if status.State != api.OperationStatusStateProcessing {
		t.Fatalf("state = %q, want processing", status.State)
	}
}

func TestCORSPreflight(t *testing.T) {
	response := serve(t, http.MethodOptions, "/v1/session/configuration", "")
	defer response.Body.Close()
	if response.StatusCode != http.StatusNoContent {
		t.Fatalf("status = %d, want 204", response.StatusCode)
	}
	if response.Header.Get("Access-Control-Allow-Origin") != "*" {
		t.Fatalf("Access-Control-Allow-Origin = %q", response.Header.Get("Access-Control-Allow-Origin"))
	}
}

func serve(t *testing.T, method, target, body string) *http.Response {
	t.Helper()
	request := httptest.NewRequest(method, target, strings.NewReader(body))
	request.Header.Set("Accept-Language", "ja")
	if body != "" {
		request.Header.Set("Content-Type", "application/json")
		request.Header.Set("Idempotency-Key", "20000000-0000-4000-8000-000000000001")
	}
	recorder := httptest.NewRecorder()
	NewHandler().ServeHTTP(recorder, request)
	return recorder.Result()
}

func decodeJSON(t *testing.T, reader io.Reader, destination any) {
	t.Helper()
	if err := json.NewDecoder(reader).Decode(destination); err != nil {
		t.Fatal(err)
	}
}
