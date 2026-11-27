# SDK Reference

> Template for `references/hardware/<device-slug>/sdk-reference.md`. Populate via `hardware-reference-builder` (Mode B).

## 1. Initialization & Teardown
- **Library Loading:** `<Header / Package / Native DLL import path>`
- **Init Sequence:** `<Exact method calls and required order>`
- **Shutdown Sequence:** `<Exact cleanup calls and handle release order>`

## 2. Core API Signatures
```text
// Paste exact verified function/method signatures here
```

## 3. Events & Callbacks
- **Callback Mechanism:** `<Delegate / Function Pointer / Event Handler / Polling>`
- **Callback Threading:** `<Invoked on internal SDK thread? Must not block? Marshal to worker?>`

## 4. Threading & Memory Rules
- **Thread Affinity:** `<Is handle bound to creating thread? Thread-safe or single-threaded?>`
- **Buffer Ownership:** `<Caller-allocated vs SDK-allocated; free function requirements>`
