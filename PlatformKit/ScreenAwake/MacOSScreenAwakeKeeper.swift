//
//  MacOSScreenAwakeKeeper.swift
//  PlatformKit
//

#if os(macOS)
import Foundation

@MainActor
public final class MacOSScreenAwakeKeeper: ScreenAwakeKeeping {
    private var activity: NSObjectProtocol?

    public init() {}

    public func setScreenAwake(_ isAwake: Bool) {
        if isAwake, activity == nil {
            activity = ProcessInfo.processInfo.beginActivity(
                options: [.idleDisplaySleepDisabled, .userInitiated],
                reason: "Keeping the screen awake")
        } else if !isAwake, let activity {
            ProcessInfo.processInfo.endActivity(activity)
            self.activity = nil
        }
    }
}

extension ScreenAwakeKeeping where Self == MacOSScreenAwakeKeeper {
    /// The screen-awake keeper for the current platform.
    public static var current: MacOSScreenAwakeKeeper { MacOSScreenAwakeKeeper() }
}
#endif
