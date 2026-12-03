//
//  View+IOSPresentation.swift
//  PlatformKit
//

#if os(iOS)
import SwiftUI

extension View {
    /// Presents `content` as a full-screen cover.
    public func adaptiveFullScreenCover<Item: Identifiable, Content: View>(
        item: Binding<Item?>,
        @ViewBuilder content: @escaping (Item) -> Content
    ) -> some View {
        fullScreenCover(item: item, content: content)
    }

    /// Hides the status bar.
    public func statusBarHiddenIfAvailable() -> some View {
        statusBarHidden()
    }
}
#endif
