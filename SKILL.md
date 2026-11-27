---
name: hardware-integration
description: End-to-end closed-loop agentic workflow for integrating new hardware devices into an existing codebase with minimal architectural disruption, automatically archiving completed integrations as reusable references.
---

# Hardware Integration Skill

Orchestrates hardware integration into an existing codebase through a strict, closed-loop phased workflow.

## Core Principles
- **Do not redesign existing architecture.** Integrate hardware using existing patterns, abstractions, DI, logging, and configuration mechanisms.
- **Smallest viable change.** Keep hardware-specific code isolated behind clear adapter boundaries.
- **Evidence-driven.** Never guess SDK APIs, protocol frames, baud rates, or hardware behavior.
- **No silent failures.** Surface initialization, connection, timeout, and disposal errors explicitly.
- **Closed-loop learning.** Archive every validated integration into `references/` so future integrations reuse proven patterns and lessons learned.

## Mandatory Execution Order
Execute phases strictly in sequence. Do not skip phases or modify production code before Phase 3 approval.

0. **Bootstrap References (If Missing)** -> If `references/codebase-architecture.md` is uncalibrated or target device files under `references/hardware/<device-slug>/` do not exist, invoke `skills/hardware-reference-builder/SKILL.md` (Mode A / Mode B) first.
1. **Discover** -> Read `references/workflow.md` (Phase 1), `references/codebase-analysis.md`, `references/codebase-architecture.md`, and any past integrations in `references/integrations/`. Run `scripts/inspect-project.sh`. Output `templates/discovery-report.md`.
2. **Analyze Hardware** -> Read `references/hardware/<device-slug>/*` and vendor documentation. Document findings and assumptions.
3. **Design Integration** -> Read `references/integration-rules.md`. Output `templates/integration-plan.md`. **Stop and request user confirmation if requirements are ambiguous or plan impacts core architecture.**
4. **Implement** -> Apply approved plan. Isolate SDK/protocol logic in adapters. Do not refactor unrelated code.
5. **Test** -> Build solution, run existing tests, add unit/integration tests covering disconnect, timeout, reconnect, and disposal.
6. **Validate** -> Run `scripts/validate-integration.sh`. Output `templates/validation-report.md`.
7. **Archive & Reference Update** -> Invoke `skills/hardware-reference-builder/SKILL.md` (Mode C) to archive all reports, record discovered quirks, and register the completed integration as a canonical reference for future hardware integrations.

## Routing Rules
- Missing codebase/hardware refs OR post-integration archival -> `skills/hardware-reference-builder/SKILL.md`
- Need codebase discovery instructions -> `references/codebase-analysis.md`
- Need project-specific architecture & past reference integrations -> `references/codebase-architecture.md` & `references/integrations/`
- Need step-by-step phase gates -> `references/workflow.md`
- Need coding, error handling, or DI constraints -> `references/integration-rules.md`
- Need device specs, protocol, SDK, or quirks -> `references/hardware/`
- Need transport-specific guidelines -> `references/transports/` (serial-rs485, tcp-udp, usb-native, custom-protocol)

## Hard Rules
- NEVER modify production code before completing Discovery and Reference Verification.
- NEVER invent SDK methods, error codes, or protocol specifications.
- NEVER refactor unrelated modules or files.
- NEVER claim physical hardware validation without actual hardware access.
- NEVER overwrite existing user configuration or secrets.
- NEVER skip Phase 7 archival after a successful integration.
