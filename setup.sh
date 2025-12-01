#!/bin/bash

# Design Tokens Setup Script
# This script automates the initial setup of the design tokens workflow

set -e  # Exit on error

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  Design Tokens Workflow Setup                              ║"
echo "║  Figma → Native iOS/Android                                ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Check Node.js
echo "🔍 Checking prerequisites..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found"
    echo "   Please install Node.js 16.0+ from https://nodejs.org/"
    exit 1
fi

NODE_VERSION=$(node --version | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 16 ]; then
    echo "❌ Node.js version $NODE_VERSION is too old"
    echo "   Please upgrade to Node.js 16.0 or higher"
    exit 1
fi

echo "✅ Node.js $(node --version) found"

# Check npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm not found"
    exit 1
fi

echo "✅ npm $(npm --version) found"

# Check Git
if ! command -v git &> /dev/null; then
    echo "⚠️  Git not found (optional but recommended)"
else
    echo "✅ Git $(git --version | awk '{print $3}') found"
fi

echo ""

# Install dependencies
echo "📦 Installing dependencies..."
npm install --no-fund --no-audit

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo ""

# Validate tokens
echo "🔍 Validating design tokens..."
npm run validate-tokens --silent

if [ $? -eq 0 ]; then
    echo "✅ All tokens validated successfully"
else
    echo "❌ Token validation failed"
    echo "   Please fix errors and run: npm run validate-tokens"
    exit 1
fi

echo ""

# Build tokens
echo "🏗️  Building design tokens..."
npm run build-tokens --silent

if [ $? -eq 0 ]; then
    echo "✅ Design tokens built successfully"
else
    echo "❌ Build failed"
    exit 1
fi

echo ""

# Summary
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  Setup Complete! 🎉                                        ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "📁 Generated files:"
echo "   iOS:     output/ios/DesignTokens.swift"
echo "   Android: output/android/values/*.xml"
echo "   Android: output/android/kotlin/DesignTokens.kt"
echo ""
echo "📚 Next steps:"
echo "   1. Review generated files in output/ directory"
echo "   2. Check usage examples in examples/ directory"
echo "   3. Read QUICK-START.md for integration guide"
echo "   4. Read other documentation files for details"
echo ""
echo "🛠️  Available commands:"
echo "   npm run build-tokens         - Build all platforms"
echo "   npm run build-tokens:ios     - Build iOS only"
echo "   npm run build-tokens:android - Build Android only"
echo "   npm run validate-tokens      - Validate token files"
echo "   npm run watch                - Watch and rebuild"
echo "   npm run clean                - Clean output directory"
echo ""
echo "💡 Pro tip: Run 'npm run watch' for automatic rebuilds during development"
echo ""
echo "Happy coding! 🚀"
echo ""

