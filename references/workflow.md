# Integration Workflow & Phase Gates

## Phase 0: Reference Calibration & Extraction (On-Demand)
**Objective:** Ensure project architecture and target hardware references exist before designing or coding.
- Check if `references/codebase-architecture.md` is calibrated (not marked `UNCALIBRATED`). If uncalibrated and codebase is accessible, run `skills/hardware-reference-builder/SKILL.md` (Mode A).
- Check if `references/hardware/<device-slug>/` exists and is populated. If missing, run `skills/hardware-reference-builder/SKILL.md` (Mode B) using vendor docs/SDK headers.
- **Gate 0:** `codebase-architecture.md` and target hardware reference files exist with no unflagged assumptions.

## Phase 1: Codebase Discovery
**Objective:** Understand existing architecture, conventions, and prior hardware integrations without modifying code.
- Read `references/codebase-architecture.md` and check `references/integrations/` for prior integrations using the same transport or SDK family.
- Run `scripts/inspect-project.sh` and follow `references/codebase-analysis.md` to verify device-specific touchpoints.
- **Gate 1:** Complete `templates/discovery-report.md`. Must identify entry points, DI container, config system, logging, background workers, and existing device abstractions.

## Phase 2: Hardware Research & Analysis
**Objective:** Extract and verify exact technical requirements from `references/hardware/<device-slug>/` and vendor docs.
- Verify `device-overview.md`, `protocol-spec.md`, `sdk-reference.md`, and `known-issues.md`.
- Identify transport layer (Serial/RS-485, TCP/UDP, USB/Native SDK, Custom Binary) and load matching guide from `references/transports/`.
- Map connection lifecycle: open -> handshake/init -> polling/event loop -> error recovery -> graceful close/dispose.
- **Gate 2:** All required parameters (ports, baud, timeouts, framing, auth, native binaries) are documented or flagged as open questions.

## Phase 3: Integration Design
**Objective:** Design a minimal, idiomatic integration plan aligned with existing patterns and past archived integrations.
- Apply rules from `references/integration-rules.md` and `references/codebase-architecture.md`.
- Define interface/abstraction boundary, adapter implementation, DTOs/models, DI registration, configuration schema, and background service lifecycle.
- **Gate 3:** Complete `templates/integration-plan.md`. Present plan to user before writing production code if any ambiguity or architectural decision exists.

## Phase 4: Implementation
**Objective:** Execute the approved integration plan cleanly.
- Create hardware adapter and protocol/SDK wrapper in dedicated namespace/folder.
- Wire configuration options (with validation) and DI registrations.
- Implement deterministic resource cleanup (`IDisposable` / `IAsyncDisposable` / RAII / context managers).
- **Gate 4:** Code compiles cleanly with zero new warnings; no unrelated files modified.

## Phase 5: Testing & Simulation
**Objective:** Verify behavior under normal and failure conditions without requiring physical hardware.
- Run full existing test suite to ensure zero regressions.
- Create mock/simulator transport or SDK wrapper for deterministic testing.
- Test: initial connection failure, mid-stream disconnect, read/write timeout, malformed frame/CRC error, automatic reconnect, and clean shutdown.
- **Gate 5:** All automated unit and integration tests pass.

## Phase 6: Validation & Handoff
**Objective:** Audit implementation against requirements and document physical verification steps.
- Run `scripts/validate-integration.sh`.
- Audit configuration templates, deployment dependencies (drivers, udev rules, native DLLs/SOs), and error logging.
- **Gate 6:** Complete `templates/validation-report.md`, clearly separating automated verification from pending physical hardware tests.

## Phase 7: Archive & Reference Update (Closed-Loop Learning)
**Objective:** Persist all integration artifacts and architectural patterns into `references/` so future hardware integrations benefit from this implementation.
- Invoke `skills/hardware-reference-builder/SKILL.md` (**Mode C: Post-Integration Archival**).
- Archive `discovery-report.md`, `integration-plan.md`, `validation-report.md`, and `integration-summary.md` under `references/integrations/<device-slug>/`.
- Update `references/hardware/<device-slug>/known-issues.md` with any newly discovered quirks or workarounds.
- Register the new adapter, DI wiring, and test suite in `references/codebase-architecture.md` under **Canonical Reference Integrations**.
- **Gate 7:** Archived files exist under `references/integrations/<device-slug>/` and `references/codebase-architecture.md` is updated.
