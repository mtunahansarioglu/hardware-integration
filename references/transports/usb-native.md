# Transport Guide: USB / Native SDK

- **Native Binary Resolution:** Ensure architecture alignment (`x64` vs `ARM64`) and verify native libraries (`.dll`/`.so`) are copied to output/publish directories.
- **P/Invoke / FFI Safety:** Pin managed buffers (`GCHandle` / `fixed` / `SafeHandle`) when passing pointers to native code. Keep delegate/callback references alive in fields to prevent garbage collection while native code holds pointers.
- **Handle Management:** Wrap raw `IntPtr` / native handles in `SafeHandle` or deterministic `IDisposable` wrappers with finalizer fallback.
- **OS Permissions:** Document Linux `udev` rules (`/etc/udev/rules.d/`) for non-root USB HID/bulk access and Windows driver signing/installation steps.
