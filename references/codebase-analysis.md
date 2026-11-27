# Codebase Analysis Checklist

Execute this checklist during Phase 0 (Calibration) or Phase 1 (Discovery) to map the target codebase:

## 1. Repository & Build System
- Identify primary language(s), runtime/framework versions, and build tools (`.sln`/`.csproj`, `package.json`, `Cargo.toml`, `pyproject.toml`, `CMakeLists.txt`).
- Locate build and test commands and verify baseline build health.

## 2. Entry Points & Composition Root
- Find application startup (`Program.cs`, `main.ts`, `main.py`, `main.cpp`, `App.xaml.cs`).
- Identify Dependency Injection container and service registration conventions.
- Identify background workers, hosted services, or event loops managing long-lived connections.

## 3. Existing Hardware / External Device Patterns
- Check `references/integrations/` for previously archived integrations in this skill package.
- Search repository for existing integrations (serial ports, sockets, USB, Modbus, OSDP, MQTT, vendor SDKs, native libraries).
- Document existing interfaces, base classes, state machines, retry policies, and health check endpoints.
- Note folder/namespace conventions for drivers, adapters, and infrastructure services.

## 4. Cross-Cutting Concerns
- **Configuration:** `appsettings.json`, `.env`, YAML/TOML, database settings, environment variables.
- **Logging & Telemetry:** Serilog, `ILogger`, Winston, Pino, `tracing`, OpenTelemetry metrics.
- **Error Handling:** Global exception handlers, `Result<T>` patterns, event bus error notifications.
- **Testing:** Test frameworks (xUnit, NUnit, Jest, Pytest, GTest), mocking libraries, and hardware simulators/fakes.
