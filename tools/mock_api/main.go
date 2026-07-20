package main

import (
	"context"
	"errors"
	"log/slog"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"example.invalid/fieldflow/mock-api/internal/mockapi"
)

func main() {
	address := os.Getenv("MOCK_API_ADDR")
	if address == "" {
		address = ":18082"
	}
	server := &http.Server{
		Addr:              address,
		Handler:           mockapi.NewHandler(),
		ReadHeaderTimeout: 5 * time.Second,
		ReadTimeout:       30 * time.Second,
		WriteTimeout:      45 * time.Second,
		IdleTimeout:       60 * time.Second,
	}

	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()
	go func() {
		<-ctx.Done()
		shutdownCtx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
		defer cancel()
		if err := server.Shutdown(shutdownCtx); err != nil {
			slog.Error("mock API shutdown failed", "error", err)
		}
	}()

	slog.Info("measurement mock API listening", "address", address)
	if err := server.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
		slog.Error("mock API stopped unexpectedly", "error", err)
		os.Exit(1)
	}
}
