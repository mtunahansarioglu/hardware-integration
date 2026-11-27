# Project-Specific Codebase Architecture

## 1. Solution & Folder Conventions
- **Solution / Root:** `<Name & relative path>`
- **Target Frameworks / Languages:** `<Versions>`
- **Hardware Adapters Location:** `<Folder & Namespace>`
- **Abstractions / Interfaces Location:** `<Folder & Namespace>`
- **Tests Location:** `<Folder & Namespace>`

## 2. Canonical Reference Integrations

| Device / Slug | Transport | Adapter File Path | DI Registration | Test Suite Path | Archive Ref |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `<existing-device>` | `<Transport>` | `<File path>` | `<DI file path>` | `<Test path>` | `<Archive path or N/A>` |

## 3. Required Abstractions & Patterns
- **Required Interfaces / Base Classes:** `<Exact interface names & methods>`
- **Device Registry / Factory Pattern:** `<How devices are resolved at runtime>`
- **Configuration Binding:** `<Config section, Options class, validation mechanism>`
- **Background Worker Pattern:** `<HostedService / Worker / Event loop>`
- **Logging & Error Reporting:** `<Logger interface, structured properties, domain error bus>`
- **Build & Test Commands:**
  - Build: `<command>`
  - Test: `<command>`
