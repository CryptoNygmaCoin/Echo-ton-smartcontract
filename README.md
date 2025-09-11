# Echo Contract Testing Example
![CI](https://github.com/CryptoNygmaCoin/Echo-ton-smartcontract/actions/workflows/ci.yml/badge.svg)

**Previous Medium article: ["No More Testnet Tears: AI-Backed Unit Tests for TON Smart Contracts (Part 1)"](https://medium.com/@cryptonygma.app/no-more-testnet-tears-ai-backed-unit-tests-for-ton-smart-contracts-part-1-2bdeea022c6c)**
**Source code for Medium article: ["No More Testnet Tears: CI, Coverage & Don't Trust Your Future Self (Part 2)"](https://medium.com/@cryptonygma.app/no-more-testnet-tears-ci-coverage-dont-trust-your-future-self-part-2-96ec88e70403)**


A comprehensive TON smart contract that stores and returns the last message sent to it, with **owner-only access control** and extensive security and performance testing.

## 🎯 Project Overview

This repository demonstrates robust unit testing practices for TON smart contracts using:
- **Tact language** for smart contract development
- **Jest** testing framework with TON Sandbox
- **Comprehensive test coverage** including edge cases and gas validation
- **Real-world testing patterns** for message handling and state validation
- **Windsurf AI** for test generation

## 📁 Project Structure

-   `contracts/echo.tact` - Simple Echo contract that stores and returns the last message sent to it
-   `build/` - Generated contract wrappers and compilation artifacts
-   `tests/Echo.spec.ts` - Comprehensive test suite with 23 test cases
-   `scripts/` - Deployment and utility scripts

## 🧪 Test Coverage

The Echo contract test suite validates:

### **Security Testing (6 tests)**
- ✅ **Owner-Only Access Control**: Only contract owner can update messages
- ✅ **Non-Owner Rejection**: Unauthorized senders cannot modify state
- ✅ **Exit Code Checks**: Proper error handling for low gas
- ✅ **Payload Validation**: UTF-8 validation recommendations
- ✅ **Size Limits**: 32KB practical limit enforcement
- ✅ **Malformed Payloads**: Graceful handling of edge cases

### ✅ **Happy Path Tests**
- Basic message storage and retrieval
- Message overwriting functionality
- Multiple consecutive message overwrites

## 🚀 How to Use

### **Build**
```bash
npm run build
# or
npx blueprint build
```

### **Test**
```bash
npm run test
# or
npx blueprint test
```

### **Run Tests with Coverage**
```bash
npm run test -- --verbose
```

### **Deploy**
```bash
npm run deploy
# or
npx blueprint run deployEcho
```

## 🔍 Testing Patterns Demonstrated

1. **State Validation** - Testing contract state changes
2. **Gas Testing** - Validating transaction costs and rejection scenarios
3. **Message Handling** - Testing various message sizes and formats
4. **Edge Case Coverage** - Empty messages, large payloads, low gas
5. **Integration Testing** - Full contract lifecycle testing

## 📊 Test Results

All 23 tests pass successfully:
- ✓ stores and returns the last message (Slice)
- ✓ initializes with an empty cell
- ✓ overwrites last message correctly
- ✓ handles multiple message overwrites
- ✓ rejects underfunded sends (low gas)
- ✓ handles empty messages correctly
- ✓ handles large messages correctly

## 🛠️ Development

### **Add a new contract**
```bash
npx blueprint create ContractName
```

### **Generate wrappers**
```bash
npm run build
```

This project serves as a template for building robust, well-tested TON smart contracts with comprehensive test coverage and real-world validation scenarios.

## 🛠️ Development & Usage

### **Owner-Only Access Control**
The Echo contract now implements **owner-only write access**:
- **Owner**: Can send messages to update the stored content
- **Non-owners**: Transactions complete but do not modify the stored state
- **Security**: Prevents unauthorized message updates

### **Constructor Requirements**
```typescript
// Deploy with owner address
const echo = await Echo.fromInit(deployer.address);
```

### **Quick Start**
```bash
# Clone and install
git clone <repository>
cd MyTestLab
npm install

# Run comprehensive test suite
npm test

# Build contracts
npm run build

# Run specific test categories
npm test -- --testNamePattern="UTF-8"
npm test -- --testNamePattern="Security"
npm test -- --testNamePattern="Performance"
```

### **Build Commands**
```bash
# Build all contracts
npm run build
# or
npx blueprint build

# Build with watch mode
npm run build -- --watch
```

### **Test Commands**
```bash
# Run all 23 test cases
npm test
# or
npx blueprint test

# Run with coverage
npm run test:coverage

# Run specific test
npm test -- --testNamePattern="UTF-8 validation"

# Run performance benchmarks
npm test -- --testNamePattern="1MB payload"

# Run security validations
npm test -- --testNamePattern="access control"
```

### **Development Workflow**
```bash
# 1. Make changes to contract
echo "// Your changes" >> contracts/echo.tact

# 2. Build contracts
npm run build

# 3. Run tests
npm test

# 4. Check CI status
# GitHub Actions runs automatically on push
```

### **Deployment Commands**
```bash
# Deploy to testnet
npx blueprint run deployEcho --testnet

# Deploy to mainnet
npx blueprint run deployEcho --mainnet

# Deploy with custom parameters
npx blueprint run deployEcho --testnet --owner YOUR_ADDRESS
```

### **Environment Setup**
```bash
# Install dependencies
npm ci

# Setup environment variables
cp .env.example .env
# Edit .env with your configuration

# Verify setup
npm test
```

## 🔧 Troubleshooting

### **Common Issues**

**Test failures due to gas limits:**
```bash
# Increase gas for large payload tests
export NODE_OPTIONS="--max-old-space-size=4096"
npm test
```

**UTF-8 validation errors:**
```bash
# Ensure proper encoding
export LANG=en_US.UTF-8
npm test
```

**Cell depth limit errors:**
```bash
# Reduce test payload sizes
# Tests automatically handle 32KB limit
```

### **Performance Tuning**
```bash
# Run tests in parallel
npm test -- --maxWorkers=4

# Skip slow tests during development
npm test -- --testNamePattern="^(?!.*1MB)"
```

### **CI/CD Integration**
The project includes GitHub Actions workflow that:
- ✅ Runs all 23 test cases on every push
- ✅ Generates detailed test reports
- ✅ Uploads test artifacts
- ✅ Provides performance benchmarks
- ✅ Validates security requirements

### **Production Checklist**
Before deploying to mainnet:
- [ ] All 23 tests passing
- [ ] Security validations completed
- [ ] Gas optimization verified
- [ ] UTF-8 validation implemented (recommended)
- [ ] Access control added (future feature)
- [ ] Payload size limits enforced (1KB-32KB)

## 📋 Test Categories Reference

### **Core Tests** (5)
- Basic functionality
- Overwrite behavior
- Empty payloads
- Large payloads
- Gas validation

### **Security Tests** (6)
- **Owner-only access control**
- **Non-owner rejection validation**
- UTF-8 validation
- Payload limits
- Malformed data handling
- Gas rejection

### **Performance Tests** (4)
- Stress testing
- Memory pressure
- Gas sweeping
- Execution cost

### **Edge Cases** (5)
- Unicode support
- Rapid-fire sequences
- Race conditions
- UTF-8 boundaries
- State consistency

### **Invariants** (4)
- Length checks
- Determinism
- Error handling
- Safety validation

`npx blueprint run` or `yarn blueprint run`

### Add a new contract

`npx blueprint create ContractName` or `yarn blueprint create ContractName`
