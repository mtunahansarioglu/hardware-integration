# Transport Guide: TCP / UDP Ethernet

- **Socket Lifecycle:** Enforce explicit connect timeout (do not rely on OS default 20-60s TCP SYN timeout). Set `NoDelay = true` for low-latency command-response protocols.
- **Keep-Alive & Half-Open Detection:** Enable TCP keep-alive or application-level heartbeat polling to detect silent cable disconnects or device freezes.
- **TCP Framing:** TCP is a byte stream; always frame messages using length-prefix or delimiter parsing. Handle partial reads and coalesced packets.
- **UDP Reliability:** For UDP, handle packet loss, out-of-order delivery, and duplicate responses using sequence IDs and bounded retries.
- **Port Reuse & Cleanup:** Close and dispose socket/stream cleanly on error before creating a new socket instance on reconnect.
