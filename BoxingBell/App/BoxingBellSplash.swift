//
//  BoxingBellSplash.swift
//  BoxingBell
//

import SwiftUI

/// A static copy of the iOS launch screen, for previewing it.
///
/// iOS draws the launch screen itself, before any Swift code runs, from the same
/// two assets named under `UILaunchScreen` in Info.plist.
struct BoxingBellSplash: View {
    var body: some View {
        ZStack {
            Color("LaunchBackground")
            Image("LaunchLogo")
        }
        .ignoresSafeArea()
    }
}

#Preview {
    BoxingBellSplash()
}
