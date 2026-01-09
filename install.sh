#!/bin/bash
set -e

VERSION="${1:-latest}"
REPO="Vigil-HQ/protoc-gen-authz"
BINARY_NAME="protoc-gen-authz"

# Detect OS and architecture
OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
    Linux*)
        OS="linux"
        ;;
    Darwin*)
        OS="darwin"
        ;;
    MINGW*|MSYS*|CYGWIN*)
        OS="windows"
        ;;
    *)
        echo "Unsupported operating system: $OS"
        exit 1
        ;;
esac

case "$ARCH" in
    x86_64|amd64)
        ARCH="amd64"
        ;;
    arm64|aarch64)
        ARCH="arm64"
        ;;
    *)
        echo "Unsupported architecture: $ARCH"
        exit 1
        ;;
esac

# Build download URL
if [ "$VERSION" = "latest" ]; then
    DOWNLOAD_URL="https://github.com/${REPO}/releases/latest/download/${BINARY_NAME}-${OS}-${ARCH}"
else
    DOWNLOAD_URL="https://github.com/${REPO}/releases/download/${VERSION}/${BINARY_NAME}-${OS}-${ARCH}"
fi

if [ "$OS" = "windows" ]; then
    DOWNLOAD_URL="${DOWNLOAD_URL}.exe"
    BINARY_NAME="${BINARY_NAME}.exe"
fi

echo "Downloading ${BINARY_NAME} ${VERSION} for ${OS}/${ARCH}..."
echo "From: ${DOWNLOAD_URL}"

# Download to a temporary location
TMP_DIR=$(mktemp -d)
TMP_FILE="${TMP_DIR}/${BINARY_NAME}"

if command -v curl >/dev/null 2>&1; then
    curl -fsSL -o "${TMP_FILE}" "${DOWNLOAD_URL}"
elif command -v wget >/dev/null 2>&1; then
    wget -q -O "${TMP_FILE}" "${DOWNLOAD_URL}"
else
    echo "Error: neither curl nor wget is available"
    exit 1
fi

# Make executable
chmod +x "${TMP_FILE}"

# Determine installation directory
if [ -w "/usr/local/bin" ]; then
    INSTALL_DIR="/usr/local/bin"
elif [ -w "${HOME}/.local/bin" ]; then
    INSTALL_DIR="${HOME}/.local/bin"
    mkdir -p "${INSTALL_DIR}"
else
    INSTALL_DIR="${HOME}/bin"
    mkdir -p "${INSTALL_DIR}"
fi

# Move to installation directory
echo "Installing to ${INSTALL_DIR}/${BINARY_NAME}..."
mv "${TMP_FILE}" "${INSTALL_DIR}/${BINARY_NAME}"

# Cleanup
rm -rf "${TMP_DIR}"

echo ""
echo "✓ ${BINARY_NAME} installed successfully to ${INSTALL_DIR}/${BINARY_NAME}"
echo ""

# Check if installation directory is in PATH
if [[ ":$PATH:" != *":${INSTALL_DIR}:"* ]]; then
    echo "⚠️  Warning: ${INSTALL_DIR} is not in your PATH"
    echo "   Add it to your PATH by adding this to your shell profile:"
    echo "   export PATH=\"\${PATH}:${INSTALL_DIR}\""
fi

echo ""
echo "Verify installation:"
echo "  ${BINARY_NAME} --help"