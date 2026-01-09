#!/bin/bash
set -e

VERSION=${1:-v1.0.0}
PLUGIN_NAME="buf.build/marketdome/plugins-authz"

echo "Building protoc-gen-authz for all platforms..."

# Build for all platforms
GOOS=linux GOARCH=amd64 go build -o protoc-gen-authz-linux-amd64 .
GOOS=linux GOARCH=arm64 go build -o protoc-gen-authz-linux-arm64 .
GOOS=darwin GOARCH=amd64 go build -o protoc-gen-authz-darwin-amd64 .
GOOS=darwin GOARCH=arm64 go build -o protoc-gen-authz-darwin-arm64 .
GOOS=windows GOARCH=amd64 go build -o protoc-gen-authz-windows-amd64.exe .

echo "All binaries built successfully!"
echo ""
echo "Pushing to Buf Schema Registry..."

# Push each binary separately
buf plugin push "$PLUGIN_NAME" \
  --create \
  --create-type check \
  --label "$VERSION" \
  --binary protoc-gen-authz-linux-amd64

buf plugin push "$PLUGIN_NAME" \
  --label "$VERSION" \
  --binary protoc-gen-authz-linux-arm64

buf plugin push "$PLUGIN_NAME" \
  --label "$VERSION" \
  --binary protoc-gen-authz-darwin-amd64

buf plugin push "$PLUGIN_NAME" \
  --label "$VERSION" \
  --binary protoc-gen-authz-darwin-arm64

buf plugin push "$PLUGIN_NAME" \
  --label "$VERSION" \
  --binary protoc-gen-authz-windows-amd64.exe

echo ""
echo "Plugin pushed successfully with label $VERSION!"