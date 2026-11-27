# Transport Guide: Serial / RS-485

- **Port Lifecycle:** Configure baud rate, parity, data bits, stop bits, and disable hardware/software flow control unless specified. Flush input/output buffers immediately after opening.
- **Half-Duplex Turnaround (RS-485):** Respect transceiver turnaround delays before transmitting next request on multi-drop buses.
- **Stream Framing:** Serial reads are stream-based, not message-based. Accumulate bytes in a ring/byte buffer and extract frames using SOF, length, and CRC/checksum validation. Discard corrupted/partial garbage bytes cleanly.
- **Bus Contention:** Serialize all bus transactions through a single queue/lock so only one request is in flight per serial bus.
- **Disconnect Handling:** Detect `IOException` / `UnauthorizedAccessException` / `ENXIO` (USB-serial unplug), dispose port handle, and transition to backoff reconnect loop.
