# Echo Contract Coverage

- ✅ Happy path (store + return message)  
- ✅ Overwrites (latest wins)  
- ✅ Underfunded send (no state change)  
- ✅ Empty payloads  
- ✅ Large payloads  
- ✅ Exit code checks (low gas failure)  
- ✅ Owner-only write path
- ✅ Non-owner rejected, state unchanged
- ✅ Constructor requires ownerAddress (tests updated)
- ✅ Privileged access enforcement validated