//
//  IOSWindowSizing.swift
//  PlatformKit
//

#if os(iOS)
import SwiftUI

extension View {
    /// iOS windows fill the screen, so this has no effect.
    public func windowMinimumFrame(width: CGFloat, height: CGFloat) -> some View {
        self
    }
}

extension Scene {
    /// iOS windows fill the screen, so this has no effect.
    public func windowDefaultSize(width: CGFloat, height: CGFloat) -> some Scene {
        self
    }
}
#endif
