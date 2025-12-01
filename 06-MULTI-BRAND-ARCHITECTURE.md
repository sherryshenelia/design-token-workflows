# Multi-Brand Architecture Design

## Status
**📋 Design Phase** - Ready for implementation when needed

## Selected Approach
**Option 1: Separate Token Files Per Brand** ⭐

---

## Architecture Overview

### Directory Structure

```
tokens/
├── core/                      # Shared primitives (same for all brands)
│   ├── spacing.json          # 4, 8, 16, 24, 32...
│   ├── typography.json       # Font sizes, weights
│   └── borders.json          # Border radius values
│
├── brands/                    # Brand-specific tokens
│   ├── brand-a/
│   │   ├── colors.json       # Brand A color palette
│   │   ├── semantic.json     # Brand A semantic colors
│   │   └── components/
│   │       ├── button.json
│   │       ├── card.json
│   │       └── header.json
│   │
│   ├── brand-b/
│   │   ├── colors.json       # Brand B color palette
│   │   ├── semantic.json
│   │   └── components/
│   │       ├── button.json
│   │       ├── card.json
│   │       └── header.json
│   │
│   └── brand-c/
│       └── ... (same structure)
│
└── shared/                    # Optional shared semantic tokens
    └── base-semantic.json
```

### Output Structure

```
output/
├── brand-a/
│   ├── ios/DesignTokens.swift
│   └── android/
│       ├── values/colors.xml
│       ├── values/dimens.xml
│       └── kotlin/DesignTokens.kt
│
├── brand-b/
│   ├── ios/DesignTokens.swift
│   └── android/...
│
└── brand-c/
    ├── ios/DesignTokens.swift
    └── android/...
```

---

## Example Token Files

### Core Tokens (Shared by All Brands)

```json
// tokens/core/spacing.json
{
  "spacing": {
    "xs": { "value": 4, "type": "dimension" },
    "sm": { "value": 8, "type": "dimension" },
    "md": { "value": 16, "type": "dimension" },
    "lg": { "value": 24, "type": "dimension" },
    "xl": { "value": 32, "type": "dimension" },
    "xxl": { "value": 48, "type": "dimension" },
    "xxxl": { "value": 64, "type": "dimension" }
  }
}
```

### Brand-Specific Colors

```json
// tokens/brands/acme/colors.json
{
  "brand": {
    "acme": {
      "colors": {
        "primary": { "value": "#FF6B00", "type": "color" },
        "secondary": { "value": "#1E3A8A", "type": "color" },
        "accent": { "value": "#10B981", "type": "color" }
      }
    }
  }
}

// tokens/brands/globex/colors.json
{
  "brand": {
    "globex": {
      "colors": {
        "primary": { "value": "#DC2626", "type": "color" },
        "secondary": { "value": "#7C3AED", "type": "color" },
        "accent": { "value": "#F59E0B", "type": "color" }
      }
    }
  }
}
```

### Brand-Specific Components

```json
// tokens/brands/acme/components/button.json
{
  "components": {
    "button": {
      "primary": {
        "background": { "value": "{brand.acme.colors.primary}", "type": "color" },
        "textColor": { "value": "#FFFFFF", "type": "color" },
        "paddingHorizontal": { "value": "{spacing.lg}", "type": "dimension" },
        "paddingVertical": { "value": "{spacing.md}", "type": "dimension" },
        "borderRadius": { "value": "{borders.radius.md}", "type": "dimension" }
      }
    }
  }
}
```

---

## Build Configuration

### Updated style-dictionary.config.js

```javascript
const StyleDictionary = require('style-dictionary');

// Define brands
const brands = ['acme', 'globex', 'initech'];

// Get brand from environment variable or build all
const targetBrand = process.env.BRAND;
const brandsTouild = targetBrand ? [targetBrand] : brands;

// Custom formats (keep existing ones)
StyleDictionary.registerFormat({
  name: 'ios-swift/tokens',
  formatter: function(dictionary) {
    // Existing iOS formatter
  }
});

StyleDictionary.registerFormat({
  name: 'android/kotlin-tokens',
  formatter: function(dictionary) {
    // Existing Android formatter
  }
});

// Generate config for each brand
const configs = brandsToBuild.map(brand => ({
  source: [
    'tokens/core/**/*.json',
    `tokens/brands/${brand}/**/*.json`,
    'tokens/shared/**/*.json'
  ],
  platforms: {
    ios: {
      transformGroup: 'ios',
      buildPath: `output/${brand}/ios/`,
      files: [{
        destination: 'DesignTokens.swift',
        format: 'ios-swift/tokens',
        options: { outputReferences: true }
      }]
    },
    android: {
      transformGroup: 'android',
      buildPath: `output/${brand}/android/`,
      files: [
        {
          destination: 'values/colors.xml',
          format: 'android/colors'
        },
        {
          destination: 'values/dimens.xml',
          format: 'android/dimens'
        },
        {
          destination: 'kotlin/DesignTokens.kt',
          format: 'android/kotlin-tokens'
        }
      ]
    }
  }
}));

module.exports = configs;
```

### Updated build.js Script

```javascript
#!/usr/bin/env node

const StyleDictionary = require('style-dictionary');
const fs = require('fs');
const path = require('path');

console.log('\n🚀 Building Design Tokens...\n');

// Load configuration
const configs = require('../config/style-dictionary.config.js');

// Determine which brands to build
const targetBrand = process.env.BRAND;
const brands = targetBrand ? [targetBrand] : ['acme', 'globex', 'initech'];

console.log(`📱 Building tokens for: ${brands.join(', ')}\n`);

// Build each brand
brands.forEach((brand, index) => {
  console.log(`\n${'='.repeat(60)}`);
  console.log(`Building Brand: ${brand.toUpperCase()}`);
  console.log('='.repeat(60));
  
  const config = configs[index];
  
  // Ensure output directories exist
  const ensureDirectoryExists = (dirPath) => {
    if (!fs.existsSync(dirPath)) {
      fs.mkdirSync(dirPath, { recursive: true });
    }
  };
  
  ensureDirectoryExists(path.join(__dirname, `../output/${brand}/ios`));
  ensureDirectoryExists(path.join(__dirname, `../output/${brand}/android/values`));
  ensureDirectoryExists(path.join(__dirname, `../output/${brand}/android/kotlin`));
  
  try {
    const styleDictionary = StyleDictionary.extend(config);
    styleDictionary.buildAllPlatforms();
    
    console.log(`\n✅ ${brand} tokens built successfully!`);
    
    // Print output files
    console.log(`\n📁 Generated files for ${brand}:`);
    console.log(`  iOS:`);
    console.log(`    ✓ output/${brand}/ios/DesignTokens.swift`);
    console.log(`  Android:`);
    console.log(`    ✓ output/${brand}/android/values/colors.xml`);
    console.log(`    ✓ output/${brand}/android/values/dimens.xml`);
    console.log(`    ✓ output/${brand}/android/kotlin/DesignTokens.kt`);
    
  } catch (error) {
    console.error(`\n❌ Build failed for ${brand}:\n`);
    console.error(error.message);
    process.exit(1);
  }
});

console.log(`\n\n${'='.repeat(60)}`);
console.log('✨ All brands built successfully!');
console.log('='.repeat(60)}\n`);
```

---

## Updated package.json Scripts

```json
{
  "scripts": {
    "build-tokens": "node scripts/build.js",
    "build-tokens:ios": "node scripts/build.js --platform=ios",
    "build-tokens:android": "node scripts/build.js --platform=android",
    "build-tokens:acme": "BRAND=acme node scripts/build.js",
    "build-tokens:globex": "BRAND=globex node scripts/build.js",
    "build-tokens:initech": "BRAND=initech node scripts/build.js",
    "validate-tokens": "node scripts/validate.js",
    "clean": "rm -rf output/*",
    "watch": "nodemon --watch tokens --exec 'npm run build-tokens'"
  }
}
```

---

## Usage Examples

### Build All Brands

```bash
npm run build-tokens
```

### Build Specific Brand

```bash
# Using npm script
npm run build-tokens:acme

# Using environment variable
BRAND=globex npm run build-tokens

# Build for iOS only, specific brand
BRAND=acme npm run build-tokens:ios
```

### Clean and Rebuild

```bash
npm run clean
npm run build-tokens
```

---

## CI/CD Integration

### GitHub Actions Example

```yaml
# .github/workflows/build-tokens.yml
name: Build Design Tokens

on:
  push:
    branches: [main, develop]
    paths:
      - 'tokens/**'
  pull_request:
    branches: [main]

jobs:
  build-tokens:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        brand: [acme, globex, initech]
    
    steps:
      - name: Checkout code
        uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '16'
      
      - name: Install dependencies
        run: npm install
      
      - name: Validate tokens
        run: npm run validate-tokens
      
      - name: Build tokens for ${{ matrix.brand }}
        run: BRAND=${{ matrix.brand }} npm run build-tokens
      
      - name: Upload artifacts
        uses: actions/upload-artifact@v3
        with:
          name: tokens-${{ matrix.brand }}
          path: output/${{ matrix.brand }}/
          retention-days: 30
      
      - name: Create release (if tag)
        if: startsWith(github.ref, 'refs/tags/')
        uses: softprops/action-gh-release@v1
        with:
          files: output/${{ matrix.brand }}/**/*
```

---

## Implementation Steps

### Phase 1: Restructure (1-2 hours)
1. ✅ Create `tokens/brands/` directory
2. ✅ Move existing tokens to `tokens/brands/default/`
3. ✅ Keep shared primitives in `tokens/core/`
4. ✅ Test build with new structure

### Phase 2: Update Build Scripts (2-3 hours)
1. ✅ Modify `config/style-dictionary.config.js` for multi-brand
2. ✅ Update `scripts/build.js` to support BRAND env var
3. ✅ Add brand-specific npm scripts
4. ✅ Test all build commands

### Phase 3: Add New Brand (1 hour per brand)
1. ✅ Create `tokens/brands/new-brand/` directory
2. ✅ Copy structure from existing brand
3. ✅ Customize colors and components
4. ✅ Build and test

### Phase 4: Documentation (1 hour)
1. ✅ Document brand creation process
2. ✅ Create brand guidelines
3. ✅ Update README with multi-brand usage

### Phase 5: CI/CD (2-3 hours)
1. ✅ Set up GitHub Actions workflow
2. ✅ Configure artifact uploads
3. ✅ Test automated builds

**Total Estimated Time: 8-12 hours**

---

## Benefits

### ✅ Advantages
- **Clear Separation**: Each brand is independent and easy to manage
- **Scalable**: Add new brands by copying structure
- **Flexible**: Brands can differ completely or share tokens
- **Simple Builds**: Straightforward Style Dictionary configuration
- **Smaller Apps**: Only include one brand per build
- **Version Control**: Easy to track brand changes
- **Team Friendly**: Different teams can own different brands

### 🎯 Use Cases
- White-label applications
- Multi-brand enterprises
- Franchise systems
- Partner branded apps
- Regional variations
- A/B testing with brand variants

---

## File Size Impact

| Scenario | Current (Single) | Multi-Brand |
|----------|------------------|-------------|
| **Token JSON files** | ~50KB | ~50KB per brand |
| **iOS generated** | ~15KB | ~15KB per brand |
| **Android generated** | ~20KB | ~20KB per brand |
| **Total per brand** | ~85KB | ~85KB (same!) |

**No overhead per app** - each app only includes one brand.

---

## Alternative Approaches Considered

### Option 2: Runtime Brand Switching
- ❌ Larger app size (all brands included)
- ❌ Runtime overhead
- ✅ Single build
- **Not chosen** - overhead not worth flexibility for most use cases

### Option 3: Theme-Based Overrides
- ✅ Minimal duplication
- ❌ Complex merging logic
- ❌ Harder to understand
- **Not chosen** - too complex for typical needs

---

## Next Steps When Ready

1. Review this document
2. Decide on initial brand names
3. Run implementation Phase 1-5
4. Test with one additional brand
5. Roll out to production

---

## Questions to Answer Before Implementation

- [ ] What are your brand names? (replace acme, globex, initech)
- [ ] Do all brands share the same spacing/typography? (usually yes)
- [ ] How different are the brands? (colors only vs. complete redesign)
- [ ] Will you need CI/CD automation?
- [ ] Do you need multiple brands in one app? (if yes, reconsider Option 2)

---

## Resources

- [Style Dictionary Documentation](https://amzn.github.io/style-dictionary/)
- [Design Tokens W3C Spec](https://design-tokens.github.io/community-group/format/)
- Current project docs: See `03-ARCHITECTURE.md`

---

**Document Created**: November 2, 2025
**Status**: Ready for implementation
**Estimated Effort**: 8-12 hours
**Complexity**: Medium



