#!/usr/bin/env node

/**
 * Validation Script for Design Tokens
 * 
 * This script validates design token JSON files for:
 * - Valid JSON syntax
 * - Circular references
 * - Missing token references
 * - Valid token structure
 */

const fs = require('fs');
const path = require('path');
const glob = require('glob');

console.log('\n🔍 Validating Design Tokens...\n');

let errorCount = 0;
const errors = [];
const warnings = [];
const allTokens = {};

// Helper function to add error
const addError = (message) => {
  errors.push(message);
  errorCount++;
};

// Helper function to add warning
const addWarning = (message) => {
  warnings.push(message);
};

// Step 1: Validate JSON syntax
console.log('1️⃣  Checking JSON syntax...');

const tokenFiles = glob.sync('tokens/**/*.json', { 
  cwd: path.join(__dirname, '..') 
});

if (tokenFiles.length === 0) {
  addError('No token files found in tokens/ directory');
} else {
  console.log(`   Found ${tokenFiles.length} token file(s)`);
}

tokenFiles.forEach(file => {
  const filePath = path.join(__dirname, '..', file);
  try {
    const content = fs.readFileSync(filePath, 'utf8');
    const parsed = JSON.parse(content);
    
    // Store tokens for later validation
    mergeDeep(allTokens, parsed);
    
    console.log(`   ✓ ${file}`);
  } catch (error) {
    addError(`Invalid JSON in ${file}:\n      ${error.message}`);
  }
});

if (errorCount === 0) {
  console.log('   ✅ All files have valid JSON syntax\n');
} else {
  console.log(`   ❌ Found ${errorCount} JSON syntax error(s)\n`);
}

// Step 2: Check for token references
console.log('2️⃣  Checking token references...');

const tokenReferences = [];
const extractReferences = (obj, path = []) => {
  for (const key in obj) {
    const value = obj[key];
    const currentPath = [...path, key];
    
    if (typeof value === 'object' && value !== null) {
      if (value.value && typeof value.value === 'string' && value.value.includes('{')) {
        // Found a reference
        const match = value.value.match(/\{([^}]+)\}/);
        if (match) {
          tokenReferences.push({
            path: currentPath.join('.'),
            reference: match[1],
            fullValue: value.value
          });
        }
      }
      extractReferences(value, currentPath);
    }
  }
};

extractReferences(allTokens);
console.log(`   Found ${tokenReferences.length} token reference(s)`);

// Step 3: Validate references exist
console.log('\n3️⃣  Validating token references...');

const getTokenValue = (path) => {
  const parts = path.split('.');
  let current = allTokens;
  
  for (const part of parts) {
    if (current && current[part]) {
      current = current[part];
    } else {
      return null;
    }
  }
  
  return current;
};

tokenReferences.forEach(ref => {
  const referenced = getTokenValue(ref.reference);
  
  if (!referenced) {
    addError(`Token reference not found: {${ref.reference}}\n      Used in: ${ref.path}`);
  } else {
    console.log(`   ✓ ${ref.reference}`);
  }
});

if (tokenReferences.length > 0 && errorCount === 0) {
  console.log('   ✅ All token references are valid\n');
} else if (tokenReferences.length === 0) {
  addWarning('No token references found. Consider using references for better maintainability.');
  console.log('   ⚠️  No token references found\n');
}

// Step 4: Check for circular references
console.log('4️⃣  Checking for circular references...');

const checkCircular = (tokenPath, visited = new Set(), chain = []) => {
  if (visited.has(tokenPath)) {
    return chain;
  }
  
  visited.add(tokenPath);
  chain.push(tokenPath);
  
  const tokenValue = getTokenValue(tokenPath);
  
  if (tokenValue && tokenValue.value && typeof tokenValue.value === 'string') {
    const match = tokenValue.value.match(/\{([^}]+)\}/);
    if (match) {
      const referencedPath = match[1];
      if (chain.includes(referencedPath)) {
        // Circular reference found
        return [...chain, referencedPath];
      }
      return checkCircular(referencedPath, visited, [...chain]);
    }
  }
  
  return null;
};

tokenReferences.forEach(ref => {
  const circular = checkCircular(ref.path);
  if (circular) {
    addError(`Circular reference detected:\n      ${circular.join(' → ')}`);
  }
});

if (errorCount === 0) {
  console.log('   ✅ No circular references found\n');
}

// Step 5: Check token structure
console.log('5️⃣  Checking token structure...');

const validateTokenStructure = (obj, path = []) => {
  for (const key in obj) {
    const value = obj[key];
    const currentPath = [...path, key];
    
    if (typeof value === 'object' && value !== null) {
      // Check if this looks like a token (has a 'value' property)
      if (value.value !== undefined) {
        // Validate token has required properties
        if (!value.type && value.value !== 'transparent') {
          addWarning(`Token missing 'type' property: ${currentPath.join('.')}`);
        }
        
        // Check for valid color format
        if (value.type === 'color' && value.value !== 'transparent' && !value.value.startsWith('{')) {
          if (!/^#[0-9A-Fa-f]{6}([0-9A-Fa-f]{2})?$/.test(value.value) && 
              !/^rgb\(/.test(value.value)) {
            addWarning(`Possibly invalid color format: ${value.value} in ${currentPath.join('.')}`);
          }
        }
      } else {
        // Recurse into nested objects
        validateTokenStructure(value, currentPath);
      }
    }
  }
};

validateTokenStructure(allTokens);

if (warnings.length === 0) {
  console.log('   ✅ Token structure looks good\n');
} else {
  console.log(`   ⚠️  Found ${warnings.length} warning(s)\n`);
}

// Print summary
console.log('═'.repeat(60));
console.log('VALIDATION SUMMARY');
console.log('═'.repeat(60));
console.log(`Token Files:  ${tokenFiles.length}`);
console.log(`References:   ${tokenReferences.length}`);
console.log(`Errors:       ${errorCount}`);
console.log(`Warnings:     ${warnings.length}`);
console.log('═'.repeat(60));

// Print all errors
if (errors.length > 0) {
  console.log('\n❌ ERRORS:\n');
  errors.forEach((error, index) => {
    console.log(`${index + 1}. ${error}\n`);
  });
}

// Print all warnings
if (warnings.length > 0) {
  console.log('\n⚠️  WARNINGS:\n');
  warnings.forEach((warning, index) => {
    console.log(`${index + 1}. ${warning}\n`);
  });
}

// Exit with appropriate code
if (errorCount > 0) {
  console.log('❌ Validation failed with errors.\n');
  process.exit(1);
} else if (warnings.length > 0) {
  console.log('✅ Validation passed with warnings.\n');
  process.exit(0);
} else {
  console.log('✅ Validation passed successfully!\n');
  process.exit(0);
}

// Helper function to deep merge objects
function mergeDeep(target, source) {
  for (const key in source) {
    if (source[key] && typeof source[key] === 'object' && !Array.isArray(source[key])) {
      if (!target[key]) {
        target[key] = {};
      }
      mergeDeep(target[key], source[key]);
    } else {
      target[key] = source[key];
    }
  }
  return target;
}

