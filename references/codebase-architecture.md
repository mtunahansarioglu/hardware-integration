# Project-Specific Codebase Architecture

> **Status:** UNCALIBRATED. Run `hardware-reference-builder` (Mode A) when codebase access is available to populate this file permanently.

## 1. Solution & Folder Conventions
- **Solution / Root:** `<To be populated by hardware-reference-builder>`
- **Hardware Adapters Location:** `<Exact folder & namespace>`
- **Abstractions / Interfaces Location:** `<Exact folder & namespace>`
- **Tests Location:** `<Exact folder & namespace>`

## 2. Canonical Reference Integrations
> Updated automatically by `hardware-reference-builder` (Mode C) after every completed integration.

| Device / Slug | Transport | Adapter File Path | DI Registration | Test Suite Path | Archive Ref |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `<e.g., baseline-device>` | `<Serial / TCP / USB>` | `<Path>` | `<Path>` | `<Path>` | `references/integrations/<slug>/` |

## 3. Required Abstractions & Patterns
- **Required Interfaces / Base Classes:** `<Exact signatures>`
- **Device Registry / Factory Pattern:** `<How devices are resolved at runtime>`
- **Configuration Binding:** `<Options class pattern & config file path>`
- **Background Worker Pattern:** `<HostedService / Worker lifecycle pattern>`
- **Logging & Telemetry:** `<Logger conventions & event/metric hooks>`
- **Build & Test Commands:** `<Exact CLI commands>`
