//
//  ScreenAwakeKeeping.swift
//  PlatformKit
//

/// Prevents the display from sleeping while the app needs it on.
@MainActor
public protocol ScreenAwakeKeeping {
    func setScreenAwake(_ isAwake: Bool)
}
