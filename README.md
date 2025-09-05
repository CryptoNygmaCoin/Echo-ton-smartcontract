# Echo Contract Testing Example

**Source code for Medium article: ["No More Testnet Tears: AI-Backed Unit Tests for TON Smart Contracts (Part 1)"](https://medium.com/@cryptonygma.app/no-more-testnet-tears-ai-backed-unit-tests-for-ton-smart-contracts-part-1-2bdeea022c6c)**

A comprehensive TON smart contract testing example featuring the Echo contract in Tact with full Jest/Sandbox test suite.

## 🎯 Project Overview

This repository demonstrates robust unit testing practices for TON smart contracts using:
- **Tact language** for smart contract development
- **Jest** testing framework with TON Sandbox
- **Comprehensive test coverage** including edge cases and gas validation
- **Real-world testing patterns** for message handling and state validation
- **Windsurf AI** for test generation

## 📁 Project Structure

-   `contracts/echo.tact` - Simple Echo contract that stores and returns the last received message
-   `build/` - Generated contract wrappers and compilation artifacts
-   `tests/Echo.spec.ts` - Comprehensive test suite with 7 test cases
-   `scripts/` - Deployment and utility scripts

## 🧪 Test Coverage

The Echo contract test suite validates:

### ✅ **Happy Path Tests**
- Basic message storage and retrieval
- Message overwriting functionality
- Multiple consecutive message overwrites

### ⚡ **Edge Cases & Validation**
- **Underfunded sends** - Low gas transaction handling
- **Empty messages** - Zero-length payload processing
- **Large messages** - Messages up to 1000 characters
- **State initialization** - Empty cell validation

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

All 7 tests pass successfully:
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

## How to use

### Build

`npx blueprint build` or `yarn blueprint build`

### Test

`npx blueprint test` or `yarn blueprint test`

### Deploy or run another script

`npx blueprint run` or `yarn blueprint run`

### Add a new contract

`npx blueprint create ContractName` or `yarn blueprint create ContractName`
