//
//  IOSScreenAwakeKeeper.swift
//  PlatformKit
//

#if os(iOS)
import UIKit

@MainActor
public final class IOSScreenAwakeKeeper: ScreenAwakeKeeping {
    public init() {}

    public func setScreenAwake(_ isAwake: Bool) {
        UIApplication.shared.isIdleTimerDisabled = isAwake
    }
}

extension ScreenAwakeKeeping where Self == IOSScreenAwakeKeeper {
    /// The screen-awake keeper for the current platform.
    public static var current: IOSScreenAwakeKeeper { IOSScreenAwakeKeeper() }
}
#endif
