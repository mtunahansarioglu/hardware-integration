---
name: hardware-reference-builder
description: Calibration, specification extraction, and post-integration archival sub-skill that generates and maintains reusable project-specific reference files for the hardware-integration skill.
---

# Hardware Reference Builder Skill

Generates and maintains verified, reusable reference documentation so `hardware-integration` builds cumulative project knowledge across every device integration.

## Operating Modes
Run the applicable mode(s):
1. **Mode A: Codebase Calibration** (Requires codebase access) -> Generates `references/codebase-architecture.md` and customizes `scripts/inspect-project.sh`.
2. **Mode B: Hardware Spec Extraction** (Requires vendor docs, datasheets, headers, or existing SDK wrappers) -> Generates `references/hardware/<device-slug>/{device-overview.md, protocol-spec.md, sdk-reference.md, known-issues.md}`.
3. **Mode C: Post-Integration Archival** (Triggered in Phase 7 after Phase 6 Validation passes) -> Archives completed reports into `references/integrations/<device-slug>/`, appends discovered quirks to `references/hardware/<device-slug>/known-issues.md`, and updates `references/codebase-architecture.md` with the new canonical reference implementation.

## Strict Evidence Rules (Zero Hallucination)
- **Codebase Facts:** Extract ONLY from actual files in the repository. Cite exact file paths, interface names, and namespace conventions.
- **Hardware Facts:** Extract ONLY from provided vendor PDFs, markdown manuals, header files (`.h`/`.hpp`), SDK definitions, or verified wrapper code.
- **Unknowns:** If a parameter (baud rate, timeout, error code, init order) is missing from provided sources, write `UNKNOWN - REQUIRES VERIFICATION` and list it under an `Open Questions` section. NEVER guess or fill with typical defaults.

## Execution Steps

### Mode A: Codebase Calibration
1. Run `../../scripts/inspect-project.sh` and inspect startup/DI files, configuration bindings, logging setup, and existing device integrations.
2. Identify canonical reference implementation(s) in the codebase (e.g., an existing driver/adapter).
3. Populate `../../references/codebase-architecture.md` using `../../templates/codebase-architecture-template.md`.
4. Update `../../SKILL.md` Phase 1 if project-specific discovery shortcuts are established.

### Mode B: Hardware Spec Extraction
1. Create directory `../../references/hardware/<device-slug>/`.
2. Copy templates from `../../references/hardware/_template/` into `../../references/hardware/<device-slug>/`.
3. Parse provided vendor documentation, protocol tables, and SDK headers.
4. Fill `device-overview.md`, `protocol-spec.md`, `sdk-reference.md`, and `known-issues.md` with exact signatures, frame byte layouts, timing values, and error codes.
5. Output a summary of populated fields and any `UNKNOWN - REQUIRES VERIFICATION` gaps requiring user/vendor clarification.

### Mode C: Post-Integration Archival (Phase 7)
1. Create archive directory `../../references/integrations/<device-slug>/`.
2. Save finalized `discovery-report.md`, `integration-plan.md`, `validation-report.md`, and `integration-summary.md` (using `../../templates/integration-archive-template.md`) into `../../references/integrations/<device-slug>/`.
3. Update `../../references/hardware/<device-slug>/known-issues.md` with any quirks, timing delays, or driver issues encountered and resolved during implementation/testing.
4. Update `../../references/codebase-architecture.md` Section 2 ("Canonical Reference Integrations") by adding a row for `<device-slug>` (transport type, adapter path, DI registration path, test path) so future integrations of the same transport type use it as their primary template.
5. Verify all cross-links and confirm archival completion.
