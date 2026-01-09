.PHONY: build clean install release tag

VERSION ?= v1.0.0
BINARY_NAME = protoc-gen-authz

# Build all platform binaries
build:
	@echo "Building $(BINARY_NAME) for all platforms..."
	GOOS=linux GOARCH=amd64 go build -o $(BINARY_NAME)-linux-amd64 .
	GOOS=linux GOARCH=arm64 go build -o $(BINARY_NAME)-linux-arm64 .
	GOOS=darwin GOARCH=amd64 go build -o $(BINARY_NAME)-darwin-amd64 .
	GOOS=darwin GOARCH=arm64 go build -o $(BINARY_NAME)-darwin-arm64 .
	GOOS=windows GOARCH=amd64 go build -o $(BINARY_NAME)-windows-amd64.exe .
	@echo "All binaries built successfully!"

# Clean build artifacts
clean:
	rm -f $(BINARY_NAME)-*
	rm -f checksums.txt

# Install locally for development
install:
	go install .

# Build and create checksums
release: build
	@echo "Creating checksums..."
	sha256sum $(BINARY_NAME)-* > checksums.txt
	@echo "Release artifacts ready!"
	@echo ""
	@echo "To create a GitHub release:"
	@echo "  1. git tag $(VERSION)"
	@echo "  2. git push origin $(VERSION)"
	@echo ""
	@echo "Or use: make tag VERSION=$(VERSION)"

# Create and push a git tag
tag:
	@echo "Creating and pushing tag $(VERSION)..."
	git tag -a $(VERSION) -m "Release $(VERSION)"
	git push origin $(VERSION)
	@echo "Tag pushed! GitHub Actions will create the release automatically."