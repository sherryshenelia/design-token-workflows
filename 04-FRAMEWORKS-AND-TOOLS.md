# Frameworks and Tools: Design Tokens Implementation

## 1. Core Tools Overview

| Tool | Purpose | License | Cost | Required |
|------|---------|---------|------|----------|
| Figma | Design platform | Proprietary | Free/Paid | ✅ Yes |
| Tokens Studio | Token management plugin | MIT | Free | ✅ Yes |
| Style Dictionary | Token transformation | Apache 2.0 | Free | ✅ Yes |
| Node.js | Runtime environment | MIT | Free | ✅ Yes |
| Git | Version control | GPL | Free | ✅ Yes |
| GitHub Actions | CI/CD | Proprietary | Free/Paid | ⚠️ Optional |

## 2. Design Tools

### 2.1 Figma

**Purpose**: Primary design tool for creating UI designs and defining design tokens

**Key Features**:
- Cloud-based collaborative design
- Component and style management
- Plugin ecosystem
- Version history
- Developer handoff tools

**Requirements**:
- Account: Free or paid plan
- Access: Web browser or desktop app
- Internet: Required for cloud sync

**Installation**:
```bash
# Desktop app (optional)
# Download from: https://www.figma.com/downloads/

# Or use web version at: https://www.figma.com
```

**Pricing**:
- Free: 3 Figma files, unlimited personal files
- Professional: $12/editor/month
- Organization: $45/editor/month
- Enterprise: $75/editor/month

**Recommendation**: Free plan is sufficient for POC, Professional for teams

### 2.2 Tokens Studio for Figma

**Purpose**: Plugin for managing design tokens within Figma

**Key Features**:
- Define tokens in Figma
- Multi-level token support (core, semantic, component)
- Token aliasing/referencing
- JSON export
- Git sync (Pro feature)
- Theme support

**Requirements**:
- Figma account
- Plugin installation

**Installation**:
1. Open Figma
2. Go to Plugins → Browse plugins
3. Search for "Tokens Studio for Figma"
4. Click Install

**Alternative Names**:
- Previously known as "Figma Tokens"
- Search for either name

**Pricing**:
- Free: Core features, local JSON export
- Pro: $5/month - Git sync, advanced features

**Recommendation**: Free version sufficient for most use cases

**Resources**:
- Documentation: https://docs.tokens.studio/
- GitHub: https://github.com/tokens-studio/figma-plugin

## 3. Transformation Tools

### 3.1 Style Dictionary

**Purpose**: Build system that transforms design tokens into platform-specific code

**Key Features**:
- Multi-platform support (iOS, Android, Web, Flutter, etc.)
- Built-in transformations and formats
- Custom transform support
- Reference resolution
- Extensible architecture

**Requirements**:
- Node.js 16.0+
- npm or yarn

**Installation**:
```bash
# Using npm
npm install -g style-dictionary

# Or as project dependency (recommended)
npm install --save-dev style-dictionary

# Using yarn
yarn add --dev style-dictionary
```

**Version**: Latest stable (currently 3.x, 4.x in beta)

**Supported Output Formats**:

**iOS**:
- Swift constants
- Objective-C constants
- UIKit extensions
- SwiftUI extensions
- Asset catalogs (.xcassets)
- Plist files

**Android**:
- XML resources (colors, dimens, styles)
- Kotlin objects
- Java constants
- Jetpack Compose theme

**Web**:
- CSS variables
- SCSS variables
- LESS variables
- JavaScript/TypeScript
- JSON

**Other**:
- Flutter (Dart)
- React Native
- CSS-in-JS
- Custom formats

**Configuration Example**:
```javascript
// style-dictionary.config.js
module.exports = {
  source: ['tokens/**/*.json'],
  platforms: {
    ios: {
      transformGroup: 'ios',
      buildPath: 'output/ios/',
      files: [{
        destination: 'DesignTokens.swift',
        format: 'ios-swift/class.swift',
        className: 'DesignTokens'
      }]
    }
  }
};
```

**Resources**:
- Documentation: https://amzn.github.io/style-dictionary/
- GitHub: https://github.com/amzn/style-dictionary
- Examples: https://github.com/amzn/style-dictionary/tree/main/examples

**Pricing**: Free (Apache 2.0 license)

### 3.2 Token Transformer (Optional)

**Purpose**: Utility to transform Tokens Studio JSON format to Style Dictionary format

**Key Features**:
- Converts Tokens Studio export to Style Dictionary input
- Handles token type conversions
- Resolves complex references

**Requirements**:
- Node.js
- Used when Tokens Studio output needs format adjustment

**Installation**:
```bash
npm install --save-dev token-transformer
```

**Usage**:
```bash
npx token-transformer input.json output.json
```

**Resources**:
- GitHub: https://github.com/tokens-studio/token-transformer
- Documentation: Included in Tokens Studio docs

**Pricing**: Free (MIT license)

## 4. Development Environment

### 4.1 Node.js

**Purpose**: JavaScript runtime for running Style Dictionary and build scripts

**Requirements**:
- Version: 16.0 or higher (18.x recommended)
- npm 8.0+ (included with Node.js)

**Installation**:

**macOS**:
```bash
# Using Homebrew
brew install node

# Or download from: https://nodejs.org/
```

**Windows**:
```bash
# Download installer from: https://nodejs.org/
# Or using Chocolatey:
choco install nodejs
```

**Linux**:
```bash
# Ubuntu/Debian
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Or use nvm (recommended)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install 18
```

**Verification**:
```bash
node --version  # Should show v16.0.0 or higher
npm --version   # Should show 8.0.0 or higher
```

**Pricing**: Free

### 4.2 Git

**Purpose**: Version control for design tokens and configuration

**Requirements**:
- Version: 2.0+

**Installation**:

**macOS**:
```bash
# Pre-installed on modern macOS, or:
brew install git
```

**Windows**:
```bash
# Download from: https://git-scm.com/downloads
# Or using Chocolatey:
choco install git
```

**Linux**:
```bash
# Ubuntu/Debian
sudo apt-get install git

# Fedora
sudo dnf install git
```

**Verification**:
```bash
git --version
```

**Pricing**: Free

## 5. CI/CD Tools (Optional but Recommended)

### 5.1 GitHub Actions

**Purpose**: Automated build and deployment of design tokens

**Key Features**:
- Triggered on commits/PRs
- Automated validation
- Automated builds
- Automated publishing

**Requirements**:
- GitHub repository
- `.github/workflows/` configuration

**Example Workflow**:
```yaml
name: Build Design Tokens

on:
  push:
    paths:
      - 'tokens/**'
  pull_request:
    paths:
      - 'tokens/**'

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      - run: npm install
      - run: npm run build-tokens
      - run: npm run validate-tokens
```

**Pricing**:
- Free: 2,000 minutes/month for private repos
- Public repos: Free unlimited

**Alternatives**:
- GitLab CI/CD
- Jenkins
- CircleCI
- Bitrise (mobile-focused)

### 5.2 Husky (Git Hooks - Optional)

**Purpose**: Pre-commit validation of token changes

**Installation**:
```bash
npm install --save-dev husky
npx husky install
npx husky add .husky/pre-commit "npm run validate-tokens"
```

**Pricing**: Free

## 6. iOS Development Tools

### 6.1 Xcode

**Purpose**: iOS/macOS development environment

**Requirements**:
- Version: 13.0+ (14.0+ recommended)
- macOS only

**Installation**:
```bash
# From Mac App Store (recommended)
# Or download from: https://developer.apple.com/xcode/

# Command Line Tools
xcode-select --install
```

**Pricing**: Free

### 6.2 Swift

**Purpose**: Programming language for iOS

**Requirements**:
- Version: 5.5+ (included with Xcode)

**Verification**:
```bash
swift --version
```

**Pricing**: Free

### 6.3 CocoaPods (Optional)

**Purpose**: Dependency manager for iOS

**Installation**:
```bash
sudo gem install cocoapods
```

**Pricing**: Free

### 6.4 Swift Package Manager (Recommended)

**Purpose**: Native dependency manager for Swift

**Requirements**:
- Included with Xcode
- No additional installation needed

**Pricing**: Free

## 7. Android Development Tools

### 7.1 Android Studio

**Purpose**: Android development environment

**Requirements**:
- Version: Arctic Fox (2020.3.1) or higher
- JDK 11+

**Installation**:
- Download from: https://developer.android.com/studio
- Available for: macOS, Windows, Linux

**Pricing**: Free

### 7.2 Gradle

**Purpose**: Build system for Android

**Requirements**:
- Version: 7.0+ (included with Android Studio)

**Installation**:
- Included with Android Studio
- Or standalone: https://gradle.org/install/

**Pricing**: Free

### 7.3 Kotlin

**Purpose**: Programming language for Android (recommended)

**Requirements**:
- Version: 1.6+ (included with Android Studio)

**Pricing**: Free

## 8. Validation and Testing Tools

### 8.1 JSON Schema Validator

**Purpose**: Validate token JSON structure

**Installation**:
```bash
npm install --save-dev ajv ajv-cli
```

**Usage**:
```bash
ajv validate -s schema.json -d tokens.json
```

**Pricing**: Free

### 8.2 Jest (Optional)

**Purpose**: JavaScript testing for custom transforms

**Installation**:
```bash
npm install --save-dev jest
```

**Pricing**: Free

## 9. Documentation Tools (Optional)

### 9.1 Storybook (Web)

**Purpose**: Visual documentation of design tokens

**Installation**:
```bash
npx storybook init
```

**Pricing**: Free

### 9.2 Zeroheight

**Purpose**: Design system documentation

**Features**:
- Figma integration
- Token documentation
- Component documentation

**Pricing**: Paid ($25-99/user/month)

**Alternatives**:
- Notion (free/paid)
- Confluence (paid)
- Custom documentation site

## 10. Recommended Tool Stack

### Minimum Viable Stack (Free)
1. ✅ Figma (Free plan)
2. ✅ Tokens Studio for Figma (Free version)
3. ✅ Style Dictionary
4. ✅ Node.js
5. ✅ Git + GitHub
6. ✅ Xcode (macOS)
7. ✅ Android Studio

**Total Cost**: $0

### Recommended Stack (Small Team)
1. ✅ Figma (Professional plan: $12/month)
2. ✅ Tokens Studio Pro (optional: $5/month)
3. ✅ Style Dictionary
4. ✅ Node.js
5. ✅ Git + GitHub
6. ✅ GitHub Actions (free tier)
7. ✅ Xcode
8. ✅ Android Studio
9. ✅ Husky for Git hooks

**Total Cost**: $12-17/user/month

### Enterprise Stack
All of the above, plus:
1. ✅ Figma (Organization/Enterprise)
2. ✅ Private npm registry
3. ✅ Enhanced CI/CD (GitHub Enterprise, Jenkins)
4. ✅ Documentation platform (Zeroheight, custom)
5. ✅ Monitoring and analytics

## 11. Installation Scripts

### 11.1 Complete Setup Script

```bash
#!/bin/bash
# setup-design-tokens.sh

echo "Setting up Design Tokens workflow..."

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "Node.js not found. Please install from https://nodejs.org/"
    exit 1
fi

echo "Node.js version: $(node --version)"

# Check Git
if ! command -v git &> /dev/null; then
    echo "Git not found. Please install Git"
    exit 1
fi

echo "Git version: $(git --version)"

# Initialize project
echo "Initializing Node.js project..."
npm init -y

# Install Style Dictionary
echo "Installing Style Dictionary..."
npm install --save-dev style-dictionary

# Install optional tools
echo "Installing additional tools..."
npm install --save-dev token-transformer
npm install --save-dev husky
npm install --save-dev ajv ajv-cli

# Create directory structure
echo "Creating directory structure..."
mkdir -p tokens/{core,semantic,components}
mkdir -p config
mkdir -p output/{ios,android}
mkdir -p scripts
mkdir -p docs

echo "Setup complete!"
echo ""
echo "Next steps:"
echo "1. Install Tokens Studio plugin in Figma"
echo "2. Create tokens in Figma"
echo "3. Export tokens to tokens/ directory"
echo "4. Configure Style Dictionary (config/style-dictionary.config.js)"
echo "5. Run: npm run build-tokens"
```

### 11.2 Package.json Scripts

```json
{
  "name": "design-tokens",
  "version": "1.0.0",
  "scripts": {
    "build-tokens": "style-dictionary build",
    "build-tokens:ios": "style-dictionary build --platform ios",
    "build-tokens:android": "style-dictionary build --platform android",
    "validate-tokens": "node scripts/validate.js",
    "clean": "rm -rf output/*",
    "watch": "nodemon --watch tokens --exec npm run build-tokens"
  },
  "devDependencies": {
    "style-dictionary": "^3.8.0",
    "token-transformer": "^0.0.32",
    "husky": "^8.0.3",
    "ajv": "^8.12.0",
    "ajv-cli": "^5.0.0",
    "nodemon": "^3.0.1"
  }
}
```

## 12. Tool Comparison Matrix

### Token Management Plugins

| Feature | Tokens Studio | Design Tokens (Sketch) | Variables (Figma Native) |
|---------|--------------|----------------------|-------------------------|
| Figma Support | ✅ Excellent | ❌ Sketch only | ✅ Native |
| JSON Export | ✅ Yes | ✅ Yes | ⚠️ Limited |
| Git Sync | ✅ Pro only | ❌ No | ❌ No |
| Multi-theme | ✅ Yes | ✅ Yes | ✅ Yes |
| Token Types | ✅ All types | ⚠️ Limited | ⚠️ Basic |
| Community | ✅ Large | ⚠️ Small | ✅ Growing |
| **Recommendation** | **Best** | Not for Figma | Future potential |

### Transformation Tools

| Feature | Style Dictionary | Theo | Diez |
|---------|-----------------|------|------|
| Platforms | ✅ 20+ | ⚠️ 10+ | ⚠️ iOS/Android/Web |
| Customization | ✅ Excellent | ⚠️ Good | ⚠️ Limited |
| Community | ✅ Large (Amazon) | ⚠️ Medium (Salesforce) | ⚠️ Small |
| Maintenance | ✅ Active | ⚠️ Less active | ❌ Archived |
| Documentation | ✅ Excellent | ⚠️ Good | ⚠️ Limited |
| **Recommendation** | **Best** | Alternative | Not recommended |

## 13. Troubleshooting

### Common Issues

**Issue**: Style Dictionary not found
```bash
# Solution
npm install -g style-dictionary
# Or use npx
npx style-dictionary build
```

**Issue**: Node.js version too old
```bash
# Solution
nvm install 18
nvm use 18
```

**Issue**: Permission errors on macOS
```bash
# Solution
sudo chown -R $(whoami) ~/.npm
```

## 14. Resources and Learning

### Official Documentation
- Style Dictionary: https://amzn.github.io/style-dictionary/
- Tokens Studio: https://docs.tokens.studio/
- W3C Design Tokens: https://design-tokens.github.io/community-group/

### Tutorials
- Style Dictionary examples: https://github.com/amzn/style-dictionary/tree/main/examples
- Tokens Studio tutorials: https://docs.tokens.studio/tutorials/getting-started

### Community
- Style Dictionary Slack: https://styleDictionary.slack.com/
- Design Tokens Community Group: https://www.w3.org/community/design-tokens/

## Summary

**Essential Tools** (All Free):
- ✅ Figma
- ✅ Tokens Studio for Figma
- ✅ Style Dictionary
- ✅ Node.js
- ✅ Git
- ✅ Xcode (macOS)
- ✅ Android Studio

**Total Setup Time**: 1-2 hours  
**Total Cost**: $0 (free tier) to $17/month (recommended)  
**Platform Support**: iOS, Android, Web, and more  
**Maintenance**: Minimal after setup

