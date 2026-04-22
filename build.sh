#!/bin/bash

# Exit on error
set -e

# Define Flutter version and path
FLUTTER_VERSION="3.19.0"
FLUTTER_SDK_URL="https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz"

# Create a directory for Flutter
mkdir -p $HOME/development
cd $HOME/development

# Download and extract Flutter
if [ ! -d "flutter" ]; then
  echo "Downloading Flutter ${FLUTTER_VERSION}..."
  curl -O $FLUTTER_SDK_URL
  tar xf flutter_linux_${FLUTTER_VERSION}-stable.tar.xz
  rm flutter_linux_${FLUTTER_VERSION}-stable.tar.xz
fi

# Add Flutter to PATH
export PATH="$PATH:$HOME/development/flutter/bin"

# Pre-download artifacts
flutter config --no-analytics
flutter doctor

# Navigate to project root
cd $GITHUB_WORKSPACE/farmer_management

# Build for web
echo "Building Flutter Web..."
flutter build web --release

# Move build to public for Vercel (optional, can just set output folder in Vercel)
# mkdir -p $GITHUB_WORKSPACE/public
# cp -r build/web/* $GITHUB_WORKSPACE/public/
