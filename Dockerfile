# ----------- Stage 1: Build the Go App -----------
FROM golang:alpine AS builder

# Set working directory
WORKDIR /app

# Install git (needed for Go modules sometimes)
RUN apk add --no-cache git

# Copy go mod files first (for caching dependencies)
COPY much-to-do/Server/MuchToDo/go.mod much-to-do/Server/MuchToDo/go.sum ./
RUN go mod download

# Copy the rest of the application
COPY much-to-do/Server/MuchToDo/ .

# Build the binary
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o app ./cmd/api/main.go

# ----------- Stage 2: Minimal Runtime Image -----------
FROM alpine:3.20

# Create non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Set working directory
WORKDIR /app

# Copy binary from builder
COPY --from=builder /app/app .

# Change ownership
RUN chown -R appuser:appgroup /app

# Switch to non-root user
USER appuser

# Expose application port
EXPOSE 8080

# Healthcheck
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s \
  CMD wget --spider http://localhost:8080/health || exit 1

# Run the app
CMD ["./app"]