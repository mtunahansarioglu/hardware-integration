# Known Issues & Hardware Quirks

> Template for `references/hardware/<device-slug>/known-issues.md`. Populate via `hardware-reference-builder` (Mode B & Mode C).

## Issue Template
- **Issue:** `<Short description>`
- **Trigger:** `<Condition causing the issue (e.g., rapid reconnect, cold boot, payload > 64 bytes)>`
- **Observed Behavior:** `<Timeout, hang, corrupted bytes, access violation>`
- **Workaround:** `<e.g., 200ms delay after port open, flush RX buffer before handshake>`
- **Verification:** `<How to confirm workaround prevents failure>`
