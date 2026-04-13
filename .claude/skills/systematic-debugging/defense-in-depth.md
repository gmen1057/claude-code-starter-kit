# Defense-in-Depth Validation

## Overview

When you fix a bug caused by invalid data, adding validation at one place
feels sufficient. But that single check can be bypassed by different code
paths, refactoring, or mocks.

**Core principle:** Validate at EVERY layer data passes through.
Make the bug structurally impossible.

## The Four Layers

### Layer 1: Entry Point Validation
Reject obviously invalid input at API/system boundary.

```python
# API endpoint
@router.post("/items")
async def create_item(request: CreateItemRequest):
    if not request.name or len(request.name) > 255:
        raise HTTPException(400, "Name is required and must be under 255 chars")
```

### Layer 2: Business Logic Validation
Ensure data makes sense for this operation.

```python
# Service layer
async def process_order(self, user_id: int, items: list):
    if not items:
        raise OrderError("Cannot process empty order")
    if any(item.quantity <= 0 for item in items):
        raise OrderError("All quantities must be positive")
```

### Layer 3: Environment Guards
Prevent dangerous operations in specific contexts.

```python
# Storage layer
async def save_file(self, key: str, data: bytes):
    if key.startswith("http"):
        raise ValueError(f"Storage key must not be a URL: {key}")
```

### Layer 4: Debug Instrumentation
Capture context for forensics.

```python
logger.info("Processing order",
    user_id=user_id,
    item_count=len(items),
    total=total,
)
```

## Applying the Pattern

1. **Trace the data flow** — Where does bad value originate?
2. **Map all checkpoints** — List every point data passes through
3. **Add validation at each layer** — Entry, business, environment, debug
4. **Test each layer** — Try to bypass layer 1, verify layer 2 catches it
