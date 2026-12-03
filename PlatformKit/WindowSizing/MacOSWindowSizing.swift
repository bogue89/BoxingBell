//
//  MacOSWindowSizing.swift
//  PlatformKit
//

#if os(macOS)
import SwiftUI

extension View {
    /// Sets the minimum size of the window or sheet showing this view.
    public func windowMinimumFrame(width: CGFloat, height: CGFloat) -> some View {
        frame(minWidth: width, minHeight: height)
    }
}

extension Scene {
    /// Sets the window's initial size and keeps it from shrinking below its content.
    public func windowDefaultSize(width: CGFloat, height: CGFloat) -> some Scene {
        defaultSize(width: width, height: height)
            .windowResizability(.contentMinSize)
    }
}
#endif
