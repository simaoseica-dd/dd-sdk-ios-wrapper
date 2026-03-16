@_exported import DatadogCore
@_exported import DatadogLogs
@_exported import DatadogTrace
@_exported import DatadogRUM
@_exported import DatadogSessionReplay
@_exported import DatadogCrashReporting
@_exported import DatadogWebViewTracking
@_exported import DatadogFlags
@_exported import DatadogProfiling
@_exported import OpenTelemetryApi
@_exported import DatadogInternal
//@_exported import Recording
//@_exported import Filters


public enum Wrapper {
    public static func touchAllTypes() {
        _ = Datadog.self
        _ = Logs.self
        _ = Trace.self
        _ = RUM.self
        _ = SessionReplay.self
        _ = CrashReporting.self
        _ = WebViewTracking.self
        _ = Flags.self
        _ = Profiling.self
    }
}
