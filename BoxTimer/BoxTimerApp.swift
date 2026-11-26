//
//  BoxTimerApp.swift
//  BoxTimer
//
//  Created by Jorge Benavides on 26/11/26.
//

import SwiftUI
import SwiftData

@main
struct BoxTimerApp: App {
    var body: some Scene {
        WindowGroup {
            SetupView()
                .preferredColorScheme(.dark)
        }
    }
}
