.PHONY: test build fmt vet

test:
	go test ./...

build:
	go build -o bin/qshield-api ./cmd/qshield-api

fmt:
	gofmt -w ./cmd ./internal ./pkg

vet:
	go vet ./...
