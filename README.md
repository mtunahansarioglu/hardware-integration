```markdown
# Hardware Integration Skill

An end-to-end, closed-loop agentic skill framework for integrating new hardware devices into an existing codebase with minimal architectural disruption.

## Core Philosophy

- **Zero Architectural Redesign:** Integrates new devices into existing abstractions, dependency injection (DI), logging, and configuration patterns rather than introducing parallel hierarchies.
- **Strict Adapter Isolation:** Wraps vendor SDKs, native P/Invoke/FFI bindings, and raw transport streams behind clean internal adapters so vendor types never leak into domain or UI layers.
- **Evidence-Driven Execution:** Prevents API or protocol hallucination by enforcing verified reference files and flagging missing parameters as `UNKNOWN - REQUIRES VERIFICATION`.
- **Closed-Loop Knowledge Retention:** Automatically archives every completed integration and discovered hardware quirk so subsequent integrations reuse proven implementations.

---

## Directory Structure

```text
hardware-integration/
├── SKILL.md                                  # Main workflow orchestrator (Phases 0–7)
├── skills/
│   └── hardware-reference-builder/
│       └── SKILL.md                          # Sub-skill for calibration, spec extraction & archival
├── references/
│   ├── codebase-architecture.md              # Project-specific architecture & canonical driver registry
│   ├── codebase-analysis.md                  # Checklist for repository & dependency discovery
│   ├── integration-rules.md                  # Concurrency, lifecycle, resilience & logging rules
│   ├── workflow.md                           # Detailed phase definitions and exit gates
│   ├── hardware/
│   │   └── _template/                        # Base templates copied per device slug
│   │       ├── device-overview.md            # Physical interface, OS, drivers & deployment reqs
│   │       ├── protocol-spec.md              # Framing, CRC, timing, retries & error code table
│   │       ├── sdk-reference.md              # Init/teardown sequence, signatures & thread affinity
│   │       └── known-issues.md               # Hardware quirks, firmware bugs & verified workarounds
│   ├── transports/
│   │   ├── serial-rs485.md                   # Half-duplex turnaround, framing & bus locking
│   │   ├── tcp-udp.md                        # Connect timeouts, keep-alive & stream framing
│   │   ├── usb-native.md                     # SafeHandle, callback pinning, DLL/SO & udev rules
│   │   └── custom-protocol.md                # State machine, pure parser & sequence correlation
│   └── integrations/
│       └── README.md                         # Archive index for completed device integrations
├── templates/
│   ├── codebase-architecture-template.md     # Schema for Mode A codebase calibration
│   ├── discovery-report.md                   # Output template for Phase 1
│   ├── integration-plan.md                   # Output template for Phase 3
│   ├── validation-report.md                  # Output template for Phase 6
│   └── integration-archive-template.md       # Output template for Phase 7 archival
└── scripts/
    ├── inspect-project.sh                    # Scans project files, configs & transport keywords
    └── validate-integration.sh               # Checks git diff & scans for hardcoded ports/IPs

```

---

## Closed-Loop Workflow (Phases 0–7)

| Phase | Name | Purpose & Key Output |
| --- | --- | --- |
| **0** | **Bootstrap References** | Runs `hardware-reference-builder` if `codebase-architecture.md` is uncalibrated (**Mode A**) or target hardware specs are missing (**Mode B**). |
| **1** | **Discover** | Inspects entry points, DI, existing device abstractions, and past archives in `references/integrations/`. Outputs `discovery-report.md`. |
| **2** | **Analyze Hardware** | Verifies transport parameters, framing, timeouts, SDK signatures, and quirks against `references/hardware/<device-slug>/`. |
| **3** | **Design Integration** | Maps adapter boundaries, concurrency locking, error recovery, and config schema into `integration-plan.md`. Pauses for user sign-off on ambiguities. |
| **4** | **Implement** | Writes isolated adapter/protocol code, configuration options, and DI registrations with deterministic resource disposal. |
| **5** | **Test & Simulate** | Runs existing tests plus new unit/simulator tests covering connect failure, timeout, mid-stream disconnect, reconnect, and shutdown. |
| **6** | **Validate & Handoff** | Audits build health, hardcoded endpoints, and deployment requirements in `validation-report.md` (separating simulated vs. physical tests). |
| **7** | **Archive & Update** | Runs `hardware-reference-builder` (**Mode C**) to archive reports under `references/integrations/<device-slug>/`, update `known-issues.md`, and register the driver in `codebase-architecture.md`. |
---

```mermaid
flowchart TD
    Start([Start: New Hardware Integration]) --> P0{Phase 0: Bootstrap References<br/>Refs Calibrated & Device Specs Exist?}
    
    P0 -- No: Uncalibrated Codebase --> ModeA[hardware-reference-builder<br/>Mode A: Codebase Calibration]
    P0 -- No: Missing Device Specs --> ModeB[hardware-reference-builder<br/>Mode B: Hardware Spec Extraction]
    ModeA --> RefArch[(references/codebase-architecture.md)]
    ModeB --> RefHW[(references/hardware/device-slug/)]
    RefArch --> P0
    RefHW --> P0

    P0 -- Yes --> P1[Phase 1: Discover<br/>Inspect Repo, DI & Past Archives]
    RefArch -.-> P1
    RefInt[(references/integrations/)] -.-> P1
    P1 --> Out1([discovery-report.md])

    Out1 --> P2[Phase 2: Analyze Hardware<br/>Verify Protocol, SDK, Timing & Quirks]
    RefHW -.-> P2
    RefTrans[(references/transports/)] -.-> P2

    P2 --> P3[Phase 3: Design Integration<br/>Adapter Boundaries, Concurrency & Config]
    P3 --> Out3([integration-plan.md])
    Out3 --> Gate3{Ambiguities or<br/>Core Impact?}
    Gate3 -- Yes --> UserSignOff([User Confirmation])
    UserSignOff --> P4
    Gate3 -- No --> P4

    P4[Phase 4: Implement<br/>Isolated Adapter, Config & DI Wiring] --> P5[Phase 5: Test & Simulate<br/>Existing Suite + Disconnect/Timeout/Reconnect]
    P5 --> P6[Phase 6: Validate & Handoff<br/>Audit Build, Hardcoded Endpoints & Deps]
    P6 --> Out6([validation-report.md])

    Out6 --> P7[Phase 7: Archive & Reference Update<br/>hardware-reference-builder: Mode C]
    P7 --> RefInt
    P7 --> RefHW
    P7 --> RefArch
    P7 --> End([End: Closed-Loop Reference Updated])
```
---

## Sub-Skill: `hardware-reference-builder`

`skills/hardware-reference-builder/SKILL.md` manages all project and device reference files across three distinct modes:

### Mode A: Codebase Calibration

* **When to run:** Once when repository access is available, or whenever core project architecture changes.
* **Inputs:** Existing repository files and canonical hardware integration examples.
* **Outputs:** Populates `references/codebase-architecture.md` (using `templates/codebase-architecture-template.md`) with exact folder paths, required interfaces, DI registration patterns, background worker conventions, and build/test CLI commands.

### Mode B: Hardware Spec Extraction

* **When to run:** Before integrating a new device (can be executed even without codebase access).
* **Inputs:** Vendor datasheets, protocol manuals, C/C++ header files, or verified SDK wrapper code.
* **Outputs:** Creates `references/hardware/<device-slug>/` from `_template/` and populates `device-overview.md`, `protocol-spec.md`, `sdk-reference.md`, and `known-issues.md`. Missing parameters are explicitly flagged as `UNKNOWN - REQUIRES VERIFICATION` rather than guessed.

### Mode C: Post-Integration Archival

* **When to run:** Automatically at **Phase 7** after **Phase 6** validation passes.
* **Inputs:** Finalized `discovery-report.md`, `integration-plan.md`, `validation-report.md`, and implementation lessons learned.
* **Outputs:**
1. Archives all reports plus `integration-summary.md` under `references/integrations/<device-slug>/`.
2. Appends newly discovered timing delays, driver bugs, or workarounds to `references/hardware/<device-slug>/known-issues.md`.
3. Registers the new adapter, DI wiring, and test suite in `references/codebase-architecture.md` under **Canonical Reference Integrations** so future devices of the same transport type reuse it as a template.



---

## Getting Started

### 1. Installation

Copy the `hardware-integration/` folder into your AI coding agent's skills directory (e.g., `.claude/skills/`, `.cursor/skills/`, or your global skills folder).

### 2. Mode A — Calibrate Your Codebase (When Repo Access Is Available)

Prompt your agent:

> *"Run `hardware-reference-builder` in Mode A to calibrate `references/codebase-architecture.md` from this repository."*

### 3. Mode B — Extract Hardware Specs (Works With or Without Repo Access)

Provide vendor PDFs, protocol tables, or SDK headers and prompt:

> *"Run `hardware-reference-builder` in Mode B for `<device-slug>` using these vendor documents."*

### 4. Run Full Integration (Includes Automatic Mode C Archival in Phase 7)

Prompt your agent:

> *"Integrate `<Device Name>` into the codebase using the `hardware-integration` skill."*
> 