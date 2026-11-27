# Architectural & Coding Rules

## 1. Architectural Alignment
- **Follow Calibrated Architecture:** Adhere strictly to folder structures, base classes, and conventions documented in `references/codebase-architecture.md`.
- **Reuse Archived Patterns:** Check `references/integrations/` first; if a previous integration uses the same transport or pattern, mirror its structure.
- **Reuse Existing Abstractions:** If the codebase already defines device interfaces (e.g., `IDevice`, `IDeviceTransport`, `ICommunicationChannel`), implement them rather than inventing a parallel hierarchy.
- **Adapter Pattern:** Wrap third-party SDKs, P/Invoke calls, or raw socket/serial streams inside an internal adapter. Never leak vendor SDK types into domain or UI layers.
- **Minimal Footprint:** Touch existing files only at explicit composition roots (DI setup, configuration binding, device factory/registry).

## 2. Lifecycle & Concurrency
- **Explicit Lifecycle:** Separate construction from connection (`ConnectAsync` / `InitializeAsync`). Never perform I/O inside constructors.
- **Thread Safety:** Guard shared transport/SDK handles against concurrent read/write races using locks, semaphores (`SemaphoreSlim`), or dedicated single-consumer channel loops.
- **Cancellation & Shutdown:** Propagate `CancellationToken` across all blocking/async I/O operations. Ensure background loops exit promptly on shutdown and release OS handles deterministically.

## 3. Resilience & Error Handling
- **Fail Loudly on Misconfiguration:** Validate required settings (port, IP, baud rate, library path) at startup or connection time with clear error messages.
- **Bounded Retries:** Implement exponential backoff with jitter for transient connection drops; never create tight infinite retry loops that flood logs or CPU.
- **Typed Exceptions / Result Objects:** Translate low-level SDK error codes or transport exceptions into domain-meaningful error states with original inner exception/context preserved.

## 4. Configuration & Observability
- **Externalized Config:** Never hardcode IP addresses, COM ports, slave IDs, timeouts, or credentials. Bind to existing configuration providers.
- **Structured Logging:** Log connection state transitions (Connecting, Connected, Disconnected, Faulted), command failures, and recovery attempts using the project's existing logger. Avoid logging raw high-frequency polling payloads at `Info` level (use `Trace`/`Debug`).
