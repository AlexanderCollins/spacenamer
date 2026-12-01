import Foundation

/// Calls `MainActor.assumeIsolated` on toolchains that can use it on macOS 13 (Swift 5.10+,
/// Xcode 15.3+), so those builds are unchanged.
///
/// Older toolchains (Swift 5.9 / Xcode 15.2, the newest Xcode that runs on macOS 13) don't
/// back-deploy `MainActor.assumeIsolated` and reject every call with "only available in
/// macOS 14.0 or newer". Only there, this falls back to an equivalent: run `operation`
/// synchronously, trapping if not on the main thread.
@_unavailableFromAsync
func mainActorAssumeIsolated<T: Sendable>(_ operation: @MainActor () throws -> T) rethrows -> T {
    #if compiler(>=5.10)
    return try MainActor.assumeIsolated(operation)
    #else
    precondition(Thread.isMainThread, "mainActorAssumeIsolated called off the main thread")
    return try withoutActuallyEscaping(operation) { op in
        try unsafeBitCast(op, to: (() throws -> T).self)()
    }
    #endif
}
