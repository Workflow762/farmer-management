#!/bin/bash

# Exit on error
set -e

# Define Flutter version and path
FLUTTER_VERSION="3.19.0"
FLUTTER_SDK_URL="https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz"

# Use a local directory in the workspace for Flutter SDK
INSTALL_DIR="$PWD/.flutter_sdk"
mkdir -p "$INSTALL_DIR"

# Download and extract Flutter if not already present
if [ ! -d "$INSTALL_DIR/flutter" ]; then
  echo "Downloading Flutter ${FLUTTER_VERSION}..."
  curl -L "$FLUTTER_SDK_URL" -o flutter.tar.xz
  tar xf flutter.tar.xz -C "$INSTALL_DIR"
  rm flutter.tar.xz
fi

# Add Flutter to PATH
export PATH="$PATH:$INSTALL_DIR/flutter/bin"

# Disable analytics for faster build
flutter config --no-analytics

# Build for web
echo "Building Flutter Web..."
# We assume we are already in the project root
flutter build web --release --base-href /

echo "Build complete. Output is in build/web"

