# Condition-Based Waiting

## Overview

Flaky tests and unreliable polling often guess at timing with arbitrary delays.
This creates race conditions.

**Core principle:** Wait for the actual condition you care about, not a guess
about how long it takes.

## When to Use

- Tests have arbitrary delays (`time.sleep`, `setTimeout`)
- Polling is flaky (passes sometimes, fails under load)
- Waiting for async operations to complete

## Core Pattern

```python
# BAD: Guessing at timing
await asyncio.sleep(5)
result = await check_status(operation_id)

# GOOD: Waiting for condition
async def wait_for_completion(operation_id, timeout=120, poll_interval=2):
    start = time.monotonic()
    while time.monotonic() - start < timeout:
        result = await check_status(operation_id)
        if result["status"] in ("completed", "failed"):
            return result
        await asyncio.sleep(poll_interval)
    raise TimeoutError(f"Operation {operation_id} timed out after {timeout}s")
```

```typescript
// BAD
await new Promise(r => setTimeout(r, 5000));
const result = await checkStatus(operationId);

// GOOD
async function waitForCompletion(operationId: string, timeout = 120000) {
  const start = Date.now();
  while (Date.now() - start < timeout) {
    const result = await checkStatus(operationId);
    if (["completed", "failed"].includes(result.status)) return result;
    await new Promise(r => setTimeout(r, 2000));
  }
  throw new Error(`Operation ${operationId} timed out`);
}
```

## Common Patterns

| Scenario | Pattern |
|----------|---------|
| Wait for async job | `poll until status in (completed, failed)` |
| Wait for file upload | `poll until file exists at destination` |
| Wait for health check | `poll until /health returns 200` |
| Wait for deploy | `poll until new version responds` |
| Wait for DB migration | `poll until schema version matches` |

## When Arbitrary Timeout IS Correct

```python
# Video processing — measured to take ~30s for a 10s clip
# Justified: based on actual performance data, not guessing
await asyncio.wait_for(process_video(), timeout=120)
```

**Requirements:**
1. Based on known timing (not guessing)
2. Comment explaining WHY this specific timeout
3. First wait for triggering condition when possible
