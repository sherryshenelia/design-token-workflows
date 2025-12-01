#!/usr/bin/env node

/**
 * Build Script for Design Tokens
 * 
 * This script builds design tokens for all platforms using Style Dictionary
 */

const StyleDictionary = require('style-dictionary');
const fs = require('fs');
const path = require('path');

console.log('\n🚀 Building Design Tokens...\n');

// Load configuration
const config = require('../config/style-dictionary.config.js');

// Create output directories if they don't exist
const ensureDirectoryExists = (dirPath) => {
  if (!fs.existsSync(dirPath)) {
    fs.mkdirSync(dirPath, { recursive: true });
  }
};

// Ensure output directories exist
ensureDirectoryExists(path.join(__dirname, '../output/ios'));
ensureDirectoryExists(path.join(__dirname, '../output/android/values'));
ensureDirectoryExists(path.join(__dirname, '../output/android/kotlin'));

// Get platform argument if provided
const args = process.argv.slice(2);
const platformFlag = args.find(arg => arg.startsWith('--platform='));
const targetPlatform = platformFlag ? platformFlag.split('=')[1] : null;

try {
  const styleDictionary = StyleDictionary.extend(config);
  
  if (targetPlatform) {
    // Build specific platform
    console.log(`📱 Building ${targetPlatform} tokens...\n`);
    styleDictionary.buildPlatform(targetPlatform);
    console.log(`\n✅ ${targetPlatform} tokens built successfully!\n`);
  } else {
    // Build all platforms
    console.log('📱 Building all platforms...\n');
    styleDictionary.buildAllPlatforms();
    console.log('\n✅ All design tokens built successfully!\n');
  }
  
  // Print output files
  console.log('📁 Generated files:');
  
  if (!targetPlatform || targetPlatform === 'ios') {
    console.log('  iOS:');
    const iosPath = path.join(__dirname, '../output/ios');
    if (fs.existsSync(iosPath)) {
      const iosFiles = fs.readdirSync(iosPath);
      iosFiles.forEach(file => {
        console.log(`    ✓ output/ios/${file}`);
      });
    }
  }
  
  if (!targetPlatform || targetPlatform === 'android') {
    console.log('  Android:');
    const androidValuesPath = path.join(__dirname, '../output/android/values');
    const androidKotlinPath = path.join(__dirname, '../output/android/kotlin');
    
    if (fs.existsSync(androidValuesPath)) {
      const androidFiles = fs.readdirSync(androidValuesPath);
      androidFiles.forEach(file => {
        console.log(`    ✓ output/android/values/${file}`);
      });
    }
    
    if (fs.existsSync(androidKotlinPath)) {
      const kotlinFiles = fs.readdirSync(androidKotlinPath);
      kotlinFiles.forEach(file => {
        console.log(`    ✓ output/android/kotlin/${file}`);
      });
    }
  }
  
  console.log('\n✨ Build complete!\n');
  
} catch (error) {
  console.error('\n❌ Build failed:\n');
  console.error(error.message);
  console.error('\n💡 Try running the validation script first:\n');
  console.error('   npm run validate-tokens\n');
  process.exit(1);
}

