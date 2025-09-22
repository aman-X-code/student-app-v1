#!/bin/bash
# Flutter project setup for Jules

echo "🚀 Setting up Flutter environment for Jules..."

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found. Please install Flutter first."
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -n 1)"

# Navigate to project directory
cd /app

# Install Flutter dependencies
echo "📦 Installing Flutter dependencies..."
flutter pub get

# Clean and rebuild to ensure fresh state
echo "🧹 Cleaning build cache..."
flutter clean

echo "📦 Reinstalling dependencies..."
flutter pub get

# Check Flutter doctor for any issues
echo "🔍 Checking Flutter environment..."
flutter doctor

# Check for any linting issues
echo "🔍 Running Flutter analyze..."
flutter analyze

echo "✅ Flutter setup complete!"
echo "🎯 Your Flutter project is ready for development in Jules!"
