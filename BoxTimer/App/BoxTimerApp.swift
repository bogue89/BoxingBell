//
//  BoxTimerApp.swift
//  BoxTimer
//

import SwiftUI
import PlatformKit

@main
struct BoxTimerApp: App {
    var body: some Scene {
        WindowGroup {
            SetupView(soundPlayer: .current, screenAwakeKeeper: .current)
                .preferredColorScheme(.dark)
                .windowMinimumFrame(width: 380, height: 640)
        }
        .windowDefaultSize(width: 440, height: 780)
    }
}
