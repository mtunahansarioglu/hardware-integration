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