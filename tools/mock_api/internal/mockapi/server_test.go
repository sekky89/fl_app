package mockapi

import (
	"encoding/json"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"example.invalid/fieldflow/mock-api/internal/api"
)

func TestStep1FixtureIsDeterministic(t *testing.T) {
	response := serve(t, http.MethodGet, "/v1/workflows/inventory/step-1/items", "")
	defer response.Body.Close()
	if response.StatusCode != http.StatusOK {
		t.Fatalf("status = %d, want 200", response.StatusCode)
	}
	var page api.Step1ItemPage
	decodeJSON(t, response.Body, &page)
	if len(page.Items) != defaultFixtureCount {
		t.Fatalf("item count = %d, want %d", len(page.Items), defaultFixtureCount)
	}
	if page.Items[0].ItemId != "arrival-00001" || page.Items[len(page.Items)-1].ItemId != "arrival-00002" {
		t.Fatalf("unexpected fixture boundary: %q ... %q", page.Items[0].ItemId, page.Items[len(page.Items)-1].ItemId)
	}
	if page.Items[0].DisplayValues[1].FieldId != "location_count" || page.Items[0].DisplayValues[1].Value != "1" {
		t.Fatalf("unexpected location_count fixture: %#v", page.Items[0].DisplayValues)
	}
}

func TestActionFailureFixtures(t *testing.T) {
	body := `{"clientOperationId":"10000000-0000-4000-8000-000000000001","step1ItemId":"arrival-1","targets":[{"itemId":"line-1","expectedVersion":"v1","inputs":[]}]}`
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
				Code        string           `json:"code"`
				FieldErrors []api.FieldError `json:"fieldErrors"`
			}
			decodeJSON(t, response.Body, &payload)
			if payload.Code != test.code {
				t.Fatalf("code = %q, want %q", payload.Code, test.code)
			}
			if test.errorKind == "validation" {
				if len(payload.FieldErrors) != 1 || payload.FieldErrors[0].TargetItemId == nil || *payload.FieldErrors[0].TargetItemId != "line-1" {
					t.Fatalf("validation target item = %#v, want line-1", payload.FieldErrors)
				}
			}
		})
	}
}

func TestAsyncActionAndOperationState(t *testing.T) {
	handler := NewHandler()
	body := `{"clientOperationId":"10000000-0000-4000-8000-000000000001","step1ItemId":"arrival-1","targets":[{"itemId":"line-1","expectedVersion":"v1","inputs":[]}]}`
	accepted := serveWithHandler(t, handler, http.MethodPost, "/v1/workflows/inventory/actions/confirm?async=on", body)
	defer accepted.Body.Close()
	if accepted.StatusCode != http.StatusAccepted {
		t.Fatalf("status = %d, want 202", accepted.StatusCode)
	}
	location := accepted.Header.Get("Location")
	if location == "" {
		t.Fatal("Location header is empty")
	}
	var acceptedBody api.ActionAccepted
	decodeJSON(t, accepted.Body, &acceptedBody)
	if acceptedBody.OperationId.Version() != 7 {
		t.Fatalf("generated operation ID = %s, want UUID v7", acceptedBody.OperationId)
	}
	if acceptedBody.ClientOperationId.String() != "10000000-0000-4000-8000-000000000001" {
		t.Fatalf("client operation ID = %q", acceptedBody.ClientOperationId)
	}

	processing := serveWithHandler(t, handler, http.MethodGet, location+"?state=processing", "")
	defer processing.Body.Close()
	var status api.OperationStatus
	decodeJSON(t, processing.Body, &status)
	if status.State != api.OperationStatusStateProcessing {
		t.Fatalf("state = %q, want processing", status.State)
	}

	completed := serveWithHandler(t, handler, http.MethodGet, location, "")
	defer completed.Body.Close()
	decodeJSON(t, completed.Body, &status)
	if status.ClientOperationId != acceptedBody.ClientOperationId || status.Result == nil {
		t.Fatalf("operation did not echo accepted identifiers: %#v", status)
	}
	if len(status.Result.ItemResults) != 1 || status.Result.ItemResults[0].ItemId != "line-1" {
		t.Fatalf("operation did not echo target results: %#v", status.Result.ItemResults)
	}

	replayed := serveWithHandler(t, handler, http.MethodPost, "/v1/workflows/inventory/actions/confirm?async=on", body)
	defer replayed.Body.Close()
	var replayedBody api.ActionAccepted
	decodeJSON(t, replayed.Body, &replayedBody)
	if replayedBody.OperationId != acceptedBody.OperationId || replayedBody.ClientOperationId != acceptedBody.ClientOperationId {
		t.Fatalf("idempotent replay changed operation identity: first=%#v replay=%#v", acceptedBody, replayedBody)
	}

	conflictingBody := `{"clientOperationId":"10000000-0000-4000-8000-000000000099","step1ItemId":"arrival-1","targets":[{"itemId":"line-99","expectedVersion":"v1","inputs":[]}]}`
	conflicting := serveWithHandler(t, handler, http.MethodPost, "/v1/workflows/inventory/actions/confirm?async=on", conflictingBody)
	defer conflicting.Body.Close()
	if conflicting.StatusCode != http.StatusConflict {
		t.Fatalf("conflicting replay status = %d, want 409", conflicting.StatusCode)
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
	return serveWithHandler(t, NewHandler(), method, target, body)
}

func serveWithHandler(t *testing.T, handler http.Handler, method, target, body string) *http.Response {
	t.Helper()
	request := httptest.NewRequest(method, target, strings.NewReader(body))
	request.Header.Set("Accept-Language", "ja")
	if body != "" {
		request.Header.Set("Content-Type", "application/json")
		request.Header.Set("Idempotency-Key", "20000000-0000-4000-8000-000000000001")
	}
	recorder := httptest.NewRecorder()
	handler.ServeHTTP(recorder, request)
	return recorder.Result()
}

func decodeJSON(t *testing.T, reader io.Reader, destination any) {
	t.Helper()
	if err := json.NewDecoder(reader).Decode(destination); err != nil {
		t.Fatal(err)
	}
}
