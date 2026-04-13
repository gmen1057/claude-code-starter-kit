# Root Cause Tracing

## Overview

Bugs often manifest deep in the call stack. Your instinct is to fix where the
error appears, but that's treating a symptom.

**Core principle:** Trace backward through the call chain until you find the
original trigger, then fix at the source.

## The Tracing Process

### 1. Observe the Symptom
```
Error: request fails with 500, user sees "Something went wrong"
```

### 2. Find Immediate Cause
```
# handler.py — database query returns None where object expected
```

### 3. Ask: What Called This?
```
handler.get_item()
  -> called by router dispatch
  -> triggered by GET /api/items/{id}
  -> which received id from client
```

### 4. Keep Tracing Up
**What value was passed?**
- Was `id` valid? Malformed? From a stale cache?
- Did the caller validate input before passing it?

### 5. Find Original Trigger
**Where did the invalid state originate?**
- Client sent a deleted item's ID from cached list?
- Race condition between delete and fetch?
- Migration left orphaned references?

## Key Principle

**NEVER fix just where the error appears.** Trace back to find the original trigger.

## Adding Stack Traces

When you can't trace manually, add instrumentation:

```python
import traceback
logger.error("DEBUG: unexpected state",
    item_id=item_id,
    status=status,
    stack="".join(traceback.format_stack()),
)
```

```typescript
console.error("DEBUG: unexpected state", {
    itemId,
    status,
    stack: new Error().stack,
});
```

## Common Trace Patterns

| Symptom | Where to Start | Common Root Cause |
|---------|---------------|-------------------|
| API returns 500 | Error handler -> route handler -> service | Unvalidated input, missing null check |
| Data inconsistency | Write path -> transaction boundary | Missing transaction, race condition |
| Auth failure | Auth middleware -> token validation | Expired token, wrong secret, clock skew |
| Timeout | Timeout handler -> upstream call | Nested timeouts exceed parent budget |
| UI shows stale data | Component -> API call -> cache | Cache invalidation missing |
