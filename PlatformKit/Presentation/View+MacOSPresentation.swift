//
//  View+MacOSPresentation.swift
//  PlatformKit
//

#if os(macOS)
import SwiftUI

extension View {
    /// `fullScreenCover` doesn't exist on macOS, so this presents a sheet.
    public func adaptiveFullScreenCover<Item: Identifiable, Content: View>(
        item: Binding<Item?>,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View {
        sheet(item: item, content: content)
    }

    /// macOS has no status bar to hide, so this has no effect.
    public func statusBarHiddenIfAvailable() -> some View {
        self
    }
}
#endif
