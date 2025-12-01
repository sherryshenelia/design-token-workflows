# Quick Start Guide

## Prerequisites

Before you begin, ensure you have:
- ✅ Node.js 16.0 or higher installed
- ✅ npm or yarn package manager
- ✅ Git installed
- ✅ Basic familiarity with command line

## 5-Minute Setup

### Step 1: Navigate to Project Directory

```bash
cd /tmp/design-tokens-project
```

### Step 2: Install Dependencies

```bash
npm install
```

This will install:
- Style Dictionary (token transformation engine)
- glob (file pattern matching)
- nodemon (file watching, optional)

### Step 3: Validate Tokens

```bash
npm run validate-tokens
```

Expected output:
```
🔍 Validating Design Tokens...

1️⃣  Checking JSON syntax...
   Found 10 token file(s)
   ✓ tokens/core/colors.json
   ✓ tokens/core/spacing.json
   ...
   ✅ All files have valid JSON syntax

2️⃣  Checking token references...
   Found 45 token reference(s)

3️⃣  Validating token references...
   ✅ All token references are valid

4️⃣  Checking for circular references...
   ✅ No circular references found

5️⃣  Checking token structure...
   ✅ Token structure looks good

════════════════════════════════════════════════════════════
VALIDATION SUMMARY
════════════════════════════════════════════════════════════
Token Files:  10
References:   45
Errors:       0
Warnings:     0
════════════════════════════════════════════════════════════

✅ Validation passed successfully!
```

### Step 4: Build Design Tokens

```bash
npm run build-tokens
```

Expected output:
```
🚀 Building Design Tokens...

📱 Building all platforms...

✅ All design tokens built successfully!

📁 Generated files:
  iOS:
    ✓ output/ios/DesignTokens.swift
  Android:
    ✓ output/android/values/colors.xml
    ✓ output/android/values/dimens.xml
    ✓ output/android/kotlin/DesignTokens.kt

✨ Build complete!
```

### Step 5: Explore Generated Files

```bash
# View iOS tokens
cat output/ios/DesignTokens.swift

# View Android colors
cat output/android/values/colors.xml

# View Android Kotlin tokens
cat output/android/kotlin/DesignTokens.kt
```

## What You Just Did

1. ✅ **Installed** Style Dictionary and dependencies
2. ✅ **Validated** 50+ design tokens across 10 JSON files
3. ✅ **Generated** native code for iOS (Swift) and Android (XML + Kotlin)
4. ✅ **Created** a type-safe design system

## Next Steps

### Option A: Try It in Your Project

#### iOS Integration

```bash
# Copy Swift files to your iOS project
cp output/ios/DesignTokens.swift /path/to/YourApp/Sources/

# In your Swift code:
# import DesignTokens
# view.backgroundColor = DesignTokens.Colors.Brand.primary
```

#### Android Integration

```bash
# Copy XML files to your Android project
cp output/android/values/*.xml /path/to/YourApp/app/src/main/res/values/

# Or copy Kotlin file
cp output/android/kotlin/DesignTokens.kt /path/to/YourApp/app/src/main/java/
```

### Option B: Review Usage Examples

```bash
# iOS usage examples
cat examples/ios/ButtonExample.swift

# Android usage examples
cat examples/android/ButtonExample.kt
```

### Option C: Customize Tokens

1. Edit token files in `tokens/` directory
2. Run `npm run validate-tokens` to check for errors
3. Run `npm run build-tokens` to regenerate code
4. Copy updated files to your project

## Available Commands

| Command | Description |
|---------|-------------|
| `npm run build-tokens` | Build tokens for all platforms |
| `npm run build-tokens:ios` | Build only iOS tokens |
| `npm run build-tokens:android` | Build only Android tokens |
| `npm run validate-tokens` | Validate token JSON files |
| `npm run clean` | Remove generated files |
| `npm run watch` | Watch tokens and rebuild on changes |

## Token Structure

```
tokens/
├── core/                    # Primitive tokens
│   ├── colors.json         # Color palette
│   ├── spacing.json        # Spacing scale
│   ├── typography.json     # Font definitions
│   └── borders.json        # Border styles
├── semantic/               # Semantic tokens
│   ├── brand-colors.json   # Brand colors
│   └── text-styles.json    # Text styles
└── components/             # Component tokens
    ├── button.json         # Button styles
    ├── card.json           # Card styles
    ├── header.json         # Header styles
    └── list.json           # List styles
```

## Common Issues

### Issue: `npm install` fails

**Solution**:
```bash
# Clear npm cache
npm cache clean --force

# Try again
npm install
```

### Issue: Permission errors on macOS/Linux

**Solution**:
```bash
# Fix npm permissions
sudo chown -R $(whoami) ~/.npm

# Or use nvm (recommended)
# See: https://github.com/nvm-sh/nvm
```

### Issue: Build fails

**Solution**:
```bash
# First, validate your tokens
npm run validate-tokens

# Check for errors in the output
# Fix any validation errors
# Then try building again
npm run build-tokens
```

## File Watching (Development Mode)

For rapid iteration during development:

```bash
# Start file watching
npm run watch
```

Now any changes to token files will automatically trigger a rebuild!

## Success Indicators

You know it's working when:

1. ✅ All validation checks pass with 0 errors
2. ✅ Generated files appear in `output/` directory
3. ✅ Swift/Kotlin files compile without errors
4. ✅ Colors and spacing match your design specifications

## Getting Help

1. **Read Documentation**: Check other `.md` files in this directory
2. **Check Examples**: Review `examples/` directory
3. **Validate First**: Always run `npm run validate-tokens` before building
4. **Check Generated Code**: Inspect `output/` files to understand structure

## What's Included in This POC

- ✅ **50+ Tokens**: Colors, spacing, typography, borders
- ✅ **3 Levels**: Core, semantic, and component tokens
- ✅ **2 Platforms**: iOS (Swift) and Android (XML + Kotlin)
- ✅ **4 Components**: Button, Card, Header, List
- ✅ **Validation**: Automated JSON and reference checking
- ✅ **Examples**: Complete usage examples for both platforms
- ✅ **Type Safety**: Generated code is fully type-safe

## Resources

- **Main Documentation**: See `README.md`
- **Feasibility**: See `01-FEASIBILITY-ASSESSMENT.md`
- **Requirements**: See `02-REQUIREMENTS.md`
- **Architecture**: See `03-ARCHITECTURE.md`
- **Tools**: See `04-FRAMEWORKS-AND-TOOLS.md`
- **POC Guide**: See `05-POC-IMPLEMENTATION.md`

## Ready for Production?

To move from POC to production:

1. ✅ Install Tokens Studio plugin in Figma
2. ✅ Set up CI/CD pipeline (GitHub Actions)
3. ✅ Expand token library for your design system
4. ✅ Create package distribution (npm, CocoaPods, Maven)
5. ✅ Train team on token usage
6. ✅ Establish governance process

## Summary

You now have a working design tokens pipeline that:
- Transforms JSON tokens into native iOS and Android code
- Validates tokens automatically
- Supports multi-level token architecture
- Generates type-safe code
- Can be integrated into any mobile project

**Total setup time**: ~5 minutes  
**Total cost**: $0 (all free tools)  
**Maintenance**: Minimal after setup

Congratulations! You've successfully set up a design tokens workflow! 🎉

