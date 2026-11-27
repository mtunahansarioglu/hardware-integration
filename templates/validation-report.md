# Hardware Integration Validation Report

## 1. Implementation Summary
- **Device Integrated:** `<Manufacturer & Model>`
- **Files Created:** `<List>`
- **Files Modified:** `<List>`

## 2. Automated Verification Results
- **Build Status:** `<PASS / FAIL>`
- **Existing Test Suite:** `<PASS / FAIL - Count>`
- **New Unit & Simulator Tests:** `<PASS / FAIL - Scenarios covered>`
  - [ ] Connection & handshake initialization
  - [ ] Normal command/response & event flow
  - [ ] Read/write timeout handling
  - [ ] Mid-operation disconnect & reconnect recovery
  - [ ] Graceful shutdown & resource disposal

## 3. Deployment & Environment Checklist
- [ ] Configuration schema documented with safe defaults
- [ ] Native drivers / SDK libraries bundled or documented
- [ ] OS permissions / firewall / udev rules documented

## 4. Pending Physical Hardware Verification
> Items below require physical device connection and were NOT executed automatically:
- [ ] Verify physical wiring, termination, and link establishment
- [ ] Validate live telemetry/command latency under load
- [ ] Verify physical cable unplug/replug recovery
- [ ] Confirm firmware version compatibility

## 5. Phase 7 Archival Status
- [ ] Archived reports saved to `references/integrations/<device-slug>/`
- [ ] New quirks appended to `references/hardware/<device-slug>/known-issues.md`
- [ ] `references/codebase-architecture.md` updated with canonical reference row
