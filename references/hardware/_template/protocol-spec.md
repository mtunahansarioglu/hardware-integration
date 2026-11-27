# Protocol Specification

> Template for `references/hardware/<device-slug>/protocol-spec.md`. Populate via `hardware-reference-builder` (Mode B).

- **Transport Layer:** `<Serial / TCP / UDP / USB Bulk / Named Pipe>`
- **Physical / Link Parameters:** `<Baud rate, Data bits, Parity, Stop bits, Flow control OR Default IP/Port>`
- **Addressing / Bus Topology:** `<Point-to-point / Multi-drop bus, Slave/Node ID range, Broadcast address>`
- **Framing & Byte Order:** `<Header/SOF, Length field, Payload, Checksum/CRC algorithm (e.g., CRC-16 Modbus), EOF, Endianness>`
- **Authentication / Encryption:** `<None / AES-128 / OSDP Secure Channel / TLS / Challenge-Response>`
- **Request / Response Flow:** `<Master-Slave polling / Unsolicited async events / Pub-Sub>`
- **Timing & Timeouts:**
  - Connection timeout: `<ms>`
  - Command response timeout: `<ms>`
  - Inter-frame / turnaround delay: `<ms>`
  - Polling interval: `<ms>`
- **Retry & Recovery Policy:** `<Max retries, backoff strategy, link-loss detection threshold>`
- **Error & Status Codes:**

| Code (Hex/Dec) | Name | Meaning | Recovery Action |
| :--- | :--- | :--- | :--- |
| `0x00` | `OK` | Command succeeded | None |
| `<0xXX>` | `<ERR_NAME>` | `<Description>` | `<Retry / Re-init / Alert>` |
