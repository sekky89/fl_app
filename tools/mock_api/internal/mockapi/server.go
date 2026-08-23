package mockapi

import (
	"compress/gzip"
	"context"
	"encoding/json"
	"fmt"
	"net/http"
	"strconv"
	"strings"
	"sync"
	"time"

	"example.invalid/fieldflow/mock-api/internal/api"
	"github.com/go-chi/chi/v5"
	"github.com/google/uuid"
)

const (
	defaultLargeCount    = 5000
	defaultHeavyCount    = 100000
	maxFixtureCount      = defaultHeavyCount
	measurementServiceID = "fieldflow-measurement-mock"
)

var fixtureTime = time.Date(2026, 7, 20, 0, 0, 0, 0, time.UTC)

type controlsKey struct{}

type controls struct {
	count     int
	errorKind string
	async     bool
	state     string
	delay     time.Duration
	gzip      bool
}

type operationRecord struct {
	operationID        uuid.UUID
	clientOperationID  uuid.UUID
	targetIDs          []string
	async              bool
	requestFingerprint string
}

type Server struct {
	mu              sync.RWMutex
	operations      map[uuid.UUID]operationRecord
	operationsByKey map[uuid.UUID]uuid.UUID
}

var _ api.StrictServerInterface = (*Server)(nil)

func NewHandler() http.Handler {
	server := &Server{
		operations:      make(map[uuid.UUID]operationRecord),
		operationsByKey: make(map[uuid.UUID]uuid.UUID),
	}
	strict := api.NewStrictHandler(server, nil)
	router := chi.NewRouter()
	router.Get("/_measurement/health", func(w http.ResponseWriter, _ *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		_ = json.NewEncoder(w).Encode(map[string]any{
			"service":       measurementServiceID,
			"schemaVersion": 1,
			"payloads": map[string]int{
				"small": 2,
				"large": defaultLargeCount,
				"heavy": defaultHeavyCount,
			},
		})
	})
	api.HandlerFromMux(strict, router)
	return corsMiddleware(controlMiddleware(router))
}

func (s *Server) GetSessionConfiguration(ctx context.Context, _ api.GetSessionConfigurationRequestObject) (api.GetSessionConfigurationResponseObject, error) {
	c := controlsFrom(ctx)
	switch c.errorKind {
	case "unauthorized":
		return api.GetSessionConfiguration401JSONResponse{UnauthorizedJSONResponse: api.UnauthorizedJSONResponse(errorResponse("auth.unauthorized", false))}, nil
	case "forbidden":
		return api.GetSessionConfiguration403JSONResponse{ForbiddenJSONResponse: api.ForbiddenJSONResponse(errorResponse("auth.forbidden", false))}, nil
	case "unavailable":
		return api.GetSessionConfiguration503JSONResponse{ServiceUnavailableJSONResponse: api.ServiceUnavailableJSONResponse{Body: errorResponse("service.unavailable", true), Headers: api.ServiceUnavailableResponseHeaders{RetryAfter: pointer(1)}}}, nil
	}

	filterIDs := []string{"all", "ready"}
	requiresConfirmation := true
	configuration := api.SessionConfiguration{
		SchemaVersion:        1,
		ConfigurationVersion: "mock-1",
		GeneratedAt:          fixtureTime,
		CurrentUser:          api.CurrentUser{UserId: "mock-user", DisplayName: "Mock User"},
		Workflows: []api.WorkflowDefinition{{
			WorkflowId: "inventory", MenuOrder: 0,
			MenuLabel: api.LocalizedText{Ja: "棚卸", En: "Inventory"},
			IconKey:   "inventory", RootRouteId: "inventory.step1",
			Step1:   api.ListStepDefinition{StepId: api.Step1, ScreenId: "workflow.step1.list", RouteId: "inventory.step1", Title: api.LocalizedText{Ja: "対象を選択", En: "Select target"}, FilterIds: &filterIDs},
			Step2:   api.ListStepDefinition{StepId: api.Step2, ScreenId: "workflow.step2.list", RouteId: "inventory.step2", Title: api.LocalizedText{Ja: "明細を確認", En: "Review items"}, FilterIds: &filterIDs},
			Actions: []api.ActionDefinition{{ActionId: "confirm", Label: api.LocalizedText{Ja: "確定", En: "Confirm"}, Target: api.SelectedItems, RequiresConfirmation: &requiresConfirmation, InputFields: []api.ActionFieldDefinition{{FieldId: "quantity", Label: api.LocalizedText{Ja: "数量", En: "Quantity"}, ValueType: api.Integer, Required: true}}}},
		}},
		Routes: []api.RouteDefinition{
			{RouteId: "inventory.step1", ScreenId: "workflow.step1.list", Path: "/workflows/:workflowId/step-1", Presentation: api.RouteDefinitionPresentationPage, Scope: api.RouteDefinitionScopeBusinessFlow},
			{RouteId: "inventory.step2", ScreenId: "workflow.step2.list", Path: "/workflows/:workflowId/step-2/:step1ItemId", ParentRouteId: pointer("inventory.step1"), Presentation: api.RouteDefinitionPresentationPage, Scope: api.RouteDefinitionScopePage},
		},
	}
	return api.GetSessionConfiguration200JSONResponse{Body: configuration, Headers: api.GetSessionConfiguration200ResponseHeaders{ETag: pointer(`"mock-1"`)}}, nil
}

func (s *Server) ListStep1Items(ctx context.Context, request api.ListStep1ItemsRequestObject) (api.ListStep1ItemsResponseObject, error) {
	c := controlsFrom(ctx)
	if response := step1Error(c.errorKind); response != nil {
		return response, nil
	}
	items := make([]api.Step1Item, c.count)
	for index := range items {
		subtitle := fmt.Sprintf("東京倉庫 / fixture %04d", index+1)
		items[index] = api.Step1Item{
			ItemId: fmt.Sprintf("arrival-%05d", index+1), Version: "v1", Title: fmt.Sprintf("入荷予定 %05d", index+1), Subtitle: &subtitle, Status: "ready",
			DisplayValues: []api.DisplayValue{
				{FieldId: "scheduled_date", Label: api.LocalizedText{Ja: "入荷予定日", En: "Scheduled date"}, Value: "2026-07-20"},
				{FieldId: "location_count", Label: api.LocalizedText{Ja: "ロケーション数", En: "Location count"}, Value: strconv.Itoa(index%9 + 1)},
			},
		}
	}
	return api.ListStep1Items200JSONResponse(api.Step1ItemPage{Items: items, HasMore: false}), nil
}

func (s *Server) ListStep2Items(ctx context.Context, request api.ListStep2ItemsRequestObject) (api.ListStep2ItemsResponseObject, error) {
	c := controlsFrom(ctx)
	if response := step2Error(c.errorKind); response != nil {
		return response, nil
	}
	items := make([]api.Step2Item, c.count)
	for index := range items {
		subtitle := fmt.Sprintf("予定数量 %d / deterministic fixture payload", index+1)
		items[index] = api.Step2Item{
			ItemId: fmt.Sprintf("line-%05d", index+1), Version: "v1", Title: fmt.Sprintf("商品 %05d", index+1), Subtitle: &subtitle, Status: "unconfirmed", AvailableActionIds: []string{"confirm"},
			DisplayValues: []api.DisplayValue{
				{FieldId: "jan_code", Label: api.LocalizedText{Ja: "JANコード", En: "JAN code"}, Value: fmt.Sprintf("490000%06d", index+1)},
				{FieldId: "expected_quantity", Label: api.LocalizedText{Ja: "予定数量", En: "Expected quantity"}, Value: strconv.Itoa(index + 1)},
				{FieldId: "unit", Label: api.LocalizedText{Ja: "単位", En: "Unit"}, Value: "個"},
			},
		}
	}
	return api.ListStep2Items200JSONResponse(api.Step2ItemPage{Step1Item: api.ItemReference{ItemId: request.Params.Step1ItemId, Version: "v1", Title: "入荷予定"}, Items: items, HasMore: false}), nil
}

func (s *Server) ExecuteWorkflowAction(ctx context.Context, request api.ExecuteWorkflowActionRequestObject) (api.ExecuteWorkflowActionResponseObject, error) {
	c := controlsFrom(ctx)
	if response := actionError(c.errorKind, firstTargetItemID(request.Body.Targets)); response != nil {
		return response, nil
	}
	record, idempotencyConflict := s.operationFor(request, c.async)
	if idempotencyConflict {
		return conflictResponse("idempotency.conflict", false), nil
	}
	if record.async {
		return api.ExecuteWorkflowAction202JSONResponse{
			Body:    api.ActionAccepted{OperationId: record.operationID, ClientOperationId: record.clientOperationID, State: api.ActionAcceptedStateAccepted, AcceptedAt: fixtureTime},
			Headers: api.ExecuteWorkflowAction202ResponseHeaders{Location: pointer("/v1/operations/" + record.operationID.String())},
		}, nil
	}
	return api.ExecuteWorkflowAction200JSONResponse(completedResult(record)), nil
}

func (s *Server) GetOperation(ctx context.Context, request api.GetOperationRequestObject) (api.GetOperationResponseObject, error) {
	c := controlsFrom(ctx)
	switch c.errorKind {
	case "unauthorized":
		return api.GetOperation401JSONResponse{UnauthorizedJSONResponse: api.UnauthorizedJSONResponse(errorResponse("auth.unauthorized", false))}, nil
	case "forbidden":
		return api.GetOperation403JSONResponse{ForbiddenJSONResponse: api.ForbiddenJSONResponse(errorResponse("auth.forbidden", false))}, nil
	case "not_found":
		return api.GetOperation404JSONResponse{NotFoundJSONResponse: api.NotFoundJSONResponse(errorResponse("operation.not_found", false))}, nil
	case "unavailable":
		return api.GetOperation503JSONResponse{ServiceUnavailableJSONResponse: api.ServiceUnavailableJSONResponse{Body: errorResponse("service.unavailable", true), Headers: api.ServiceUnavailableResponseHeaders{RetryAfter: pointer(1)}}}, nil
	}
	record, ok := s.operation(request.OperationId)
	if !ok {
		return api.GetOperation404JSONResponse{NotFoundJSONResponse: api.NotFoundJSONResponse(errorResponse("operation.not_found", false))}, nil
	}
	status := api.OperationStatus{OperationId: record.operationID, ClientOperationId: record.clientOperationID, State: api.OperationStatusStateCompleted, UpdatedAt: fixtureTime}
	switch c.state {
	case "accepted":
		status.State = api.OperationStatusStateAccepted
	case "processing":
		status.State = api.OperationStatusStateProcessing
	case "failed":
		status.State = api.OperationStatusStateFailed
		status.Error = pointer(errorResponse("operation.failed", true))
	default:
		status.Result = pointer(completedResult(record))
	}
	return api.GetOperation200JSONResponse(status), nil
}

func (s *Server) operationFor(request api.ExecuteWorkflowActionRequestObject, asynchronous bool) (operationRecord, bool) {
	key := request.Params.IdempotencyKey
	fingerprint := actionRequestFingerprint(request)
	s.mu.Lock()
	defer s.mu.Unlock()
	if operationID, ok := s.operationsByKey[key]; ok {
		record := s.operations[operationID]
		return record, record.requestFingerprint != fingerprint
	}

	targetIDs := make([]string, len(request.Body.Targets))
	for index, target := range request.Body.Targets {
		targetIDs[index] = target.ItemId
	}
	operationID := uuid.NewSHA1(uuid.NameSpaceURL, []byte("fieldflow.mock.operation/"+key.String()))
	record := operationRecord{
		operationID:        operationID,
		clientOperationID:  request.Body.ClientOperationId,
		targetIDs:          targetIDs,
		async:              asynchronous,
		requestFingerprint: fingerprint,
	}
	s.operations[operationID] = record
	s.operationsByKey[key] = operationID
	return record, false
}

func actionRequestFingerprint(request api.ExecuteWorkflowActionRequestObject) string {
	body, _ := json.Marshal(request.Body)
	return string(request.WorkflowId) + "\x00" + string(request.ActionId) + "\x00" + string(body)
}

func (s *Server) operation(operationID uuid.UUID) (operationRecord, bool) {
	s.mu.RLock()
	defer s.mu.RUnlock()
	record, ok := s.operations[operationID]
	return record, ok
}

func completedResult(record operationRecord) api.ActionExecutionResult {
	results := make([]api.ActionItemResult, len(record.targetIDs))
	for index, targetID := range record.targetIDs {
		newVersion := "v2"
		results[index] = api.ActionItemResult{ItemId: targetID, State: api.ActionItemResultStateCompleted, NewVersion: &newVersion}
	}
	return api.ActionExecutionResult{
		OperationId:       record.operationID,
		ClientOperationId: record.clientOperationID,
		State:             api.ActionExecutionResultStateCompleted,
		CompletedAt:       fixtureTime,
		ItemResults:       results,
	}
}

func step1Error(kind string) api.ListStep1ItemsResponseObject {
	switch kind {
	case "bad_request":
		return api.ListStep1Items400JSONResponse{BadRequestJSONResponse: api.BadRequestJSONResponse(errorResponse("request.invalid", false))}
	case "unauthorized":
		return api.ListStep1Items401JSONResponse{UnauthorizedJSONResponse: api.UnauthorizedJSONResponse(errorResponse("auth.unauthorized", false))}
	case "forbidden":
		return api.ListStep1Items403JSONResponse{ForbiddenJSONResponse: api.ForbiddenJSONResponse(errorResponse("auth.forbidden", false))}
	case "not_found":
		return api.ListStep1Items404JSONResponse{NotFoundJSONResponse: api.NotFoundJSONResponse(errorResponse("workflow.not_found", false))}
	case "unavailable":
		return api.ListStep1Items503JSONResponse{ServiceUnavailableJSONResponse: api.ServiceUnavailableJSONResponse{Body: errorResponse("service.unavailable", true), Headers: api.ServiceUnavailableResponseHeaders{RetryAfter: pointer(1)}}}
	default:
		return nil
	}
}

func step2Error(kind string) api.ListStep2ItemsResponseObject {
	switch response := step1Error(kind).(type) {
	case api.ListStep1Items400JSONResponse:
		return api.ListStep2Items400JSONResponse{BadRequestJSONResponse: response.BadRequestJSONResponse}
	case api.ListStep1Items401JSONResponse:
		return api.ListStep2Items401JSONResponse{UnauthorizedJSONResponse: response.UnauthorizedJSONResponse}
	case api.ListStep1Items403JSONResponse:
		return api.ListStep2Items403JSONResponse{ForbiddenJSONResponse: response.ForbiddenJSONResponse}
	case api.ListStep1Items404JSONResponse:
		return api.ListStep2Items404JSONResponse{NotFoundJSONResponse: response.NotFoundJSONResponse}
	case api.ListStep1Items503JSONResponse:
		return api.ListStep2Items503JSONResponse{ServiceUnavailableJSONResponse: response.ServiceUnavailableJSONResponse}
	default:
		return nil
	}
}

func firstTargetItemID(targets []api.ActionTarget) *string {
	if len(targets) == 0 {
		return nil
	}
	return &targets[0].ItemId
}

func actionError(kind string, targetItemID *string) api.ExecuteWorkflowActionResponseObject {
	switch kind {
	case "bad_request":
		return api.ExecuteWorkflowAction400JSONResponse{BadRequestJSONResponse: api.BadRequestJSONResponse(errorResponse("request.invalid", false))}
	case "unauthorized":
		return api.ExecuteWorkflowAction401JSONResponse{UnauthorizedJSONResponse: api.UnauthorizedJSONResponse(errorResponse("auth.unauthorized", false))}
	case "forbidden":
		return api.ExecuteWorkflowAction403JSONResponse{ForbiddenJSONResponse: api.ForbiddenJSONResponse(errorResponse("auth.forbidden", false))}
	case "not_found":
		return api.ExecuteWorkflowAction404JSONResponse{NotFoundJSONResponse: api.NotFoundJSONResponse(errorResponse("action.not_found", false))}
	case "conflict":
		return conflictResponse("version.conflict", false)
	case "locked", "pessimistic_lock":
		return conflictResponse("pessimistic_lock.conflict", true)
	case "validation":
		return api.ExecuteWorkflowAction422JSONResponse{ValidationFailedJSONResponse: api.ValidationFailedJSONResponse(api.ValidationErrorResponse{ErrorId: uuid.MustParse("00000000-0000-4000-8000-000000000004"), Code: "validation.failed", Parameters: []api.ErrorParameter{}, Retryable: false, FieldErrors: []api.FieldError{{TargetItemId: targetItemID, FieldId: "quantity", Code: "quantity.out_of_range", Parameters: []api.ErrorParameter{{Name: "maximum", Value: "999"}}}}})}
	case "rate_limit":
		return api.ExecuteWorkflowAction429JSONResponse{TooManyRequestsJSONResponse: api.TooManyRequestsJSONResponse{Body: errorResponse("rate_limit.exceeded", true), Headers: api.TooManyRequestsResponseHeaders{RetryAfter: pointer(1)}}}
	case "unavailable":
		return api.ExecuteWorkflowAction503JSONResponse{ServiceUnavailableJSONResponse: api.ServiceUnavailableJSONResponse{Body: errorResponse("service.unavailable", true), Headers: api.ServiceUnavailableResponseHeaders{RetryAfter: pointer(1)}}}
	default:
		return nil
	}
}

func conflictResponse(code string, retryable bool) api.ExecuteWorkflowActionResponseObject {
	return api.ExecuteWorkflowAction409JSONResponse{ConflictJSONResponse: api.ConflictJSONResponse{Body: errorResponse(code, retryable), Headers: api.ConflictResponseHeaders{RetryAfter: pointer(1)}}}
}

func errorResponse(code string, retryable bool) api.ErrorResponse {
	return api.ErrorResponse{ErrorId: uuid.MustParse("00000000-0000-4000-8000-000000000003"), Code: code, Parameters: []api.ErrorParameter{}, Retryable: retryable}
}

func controlsFrom(ctx context.Context) controls {
	value, _ := ctx.Value(controlsKey{}).(controls)
	if value.count == 0 {
		value.count = 2
	}
	return value
}

func controlMiddleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		c := parseControls(r)
		w.Header().Set("X-Mock-Item-Count", strconv.Itoa(c.count))
		w.Header().Set("X-Mock-Delay-Ms", strconv.FormatInt(c.delay.Milliseconds(), 10))
		if c.delay > 0 {
			timer := time.NewTimer(c.delay)
			defer timer.Stop()
			select {
			case <-r.Context().Done():
				return
			case <-timer.C:
			}
		}
		if c.gzip && r.Method != http.MethodOptions {
			w.Header().Set("Content-Encoding", "gzip")
			w.Header().Add("Vary", "Accept-Encoding")
			writer := gzip.NewWriter(w)
			defer writer.Close()
			w = &gzipResponseWriter{ResponseWriter: w, writer: writer}
		}
		next.ServeHTTP(w, r.WithContext(context.WithValue(r.Context(), controlsKey{}, c)))
	})
}

type gzipResponseWriter struct {
	http.ResponseWriter
	writer *gzip.Writer
}

func (w *gzipResponseWriter) Write(data []byte) (int, error) { return w.writer.Write(data) }

func parseControls(r *http.Request) controls {
	value := func(queryName, headerName string) string {
		if header := strings.TrimSpace(r.Header.Get(headerName)); header != "" {
			return header
		}
		return strings.TrimSpace(r.URL.Query().Get(queryName))
	}
	c := controls{count: 2, errorKind: value("error", "X-Mock-Error"), state: value("state", "X-Mock-State")}
	switch value("size", "X-Mock-Size") {
	case "large":
		c.count = defaultLargeCount
	case "heavy":
		c.count = defaultHeavyCount
	}
	if count, err := strconv.Atoi(value("count", "X-Mock-Count")); err == nil && count > 0 {
		c.count = min(count, maxFixtureCount)
	}
	if delay, err := strconv.Atoi(value("delayMs", "X-Mock-Delay-Ms")); err == nil && delay > 0 {
		c.delay = time.Duration(min(delay, 30000)) * time.Millisecond
	}
	c.gzip = enabled(value("gzip", "X-Mock-Gzip"))
	c.async = enabled(value("async", "X-Mock-Async"))
	return c
}

func enabled(value string) bool {
	switch strings.ToLower(value) {
	case "1", "on", "true", "yes":
		return true
	default:
		return false
	}
}

func corsMiddleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Access-Control-Allow-Origin", "*")
		w.Header().Set("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
		w.Header().Set("Access-Control-Allow-Headers", "Accept-Language, Authorization, Content-Type, Idempotency-Key, X-Request-Id, X-Mock-Async, X-Mock-Count, X-Mock-Delay-Ms, X-Mock-Error, X-Mock-Gzip, X-Mock-Size, X-Mock-State")
		if r.Method == http.MethodOptions {
			w.WriteHeader(http.StatusNoContent)
			return
		}
		next.ServeHTTP(w, r)
	})
}

func pointer[T any](value T) *T { return &value }
