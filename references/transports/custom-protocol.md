# Transport Guide: Custom Binary / State-Machine Protocol

- **Explicit State Machine:** Model device states explicitly (`Disconnected`, `Connecting`, `Handshaking`, `Ready`, `Faulted`, `Disposing`). Reject application commands when not in `Ready` state.
- **Deterministic Parser:** Implement frame parsing as a pure, side-effect-free state machine/parser class so it can be unit-tested thoroughly with hex byte fixtures.
- **Endianness & Alignment:** Use explicit endian-aware readers/writers (`BinaryPrimitives`, `struct.unpack`) rather than host-dependent memory casts.
- **Correlation & Timeouts:** Correlate requests and responses via sequence/transaction IDs and cancel pending `TaskCompletionSource` / futures on timeout or disconnect.
