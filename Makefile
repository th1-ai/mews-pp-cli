.PHONY: build test lint install clean

build:
	go build -o bin/mews-pp-cli ./cmd/mews-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/mews-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/mews-pp-mcp ./cmd/mews-pp-mcp

install-mcp:
	go install ./cmd/mews-pp-mcp

build-all: build build-mcp
