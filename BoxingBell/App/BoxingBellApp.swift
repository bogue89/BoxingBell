//
//  BoxingBellApp.swift
//  BoxingBell
//

import SwiftUI
import PlatformKit

@main
struct BoxingBellApp: App {
    var body: some Scene {
        WindowGroup {
            SetupView(soundPlayer: .current, screenAwakeKeeper: .current)
                .preferredColorScheme(.dark)
                .windowMinimumFrame(width: 380, height: 640)
        }
        .windowDefaultSize(width: 440, height: 780)
    }
}
