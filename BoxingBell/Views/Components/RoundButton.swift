//
//  RoundButton.swift
//  BoxingBell
//

import SwiftUI

struct RoundButton: View {
    let symbol: String
    let enabled: Bool
    let action: () -> Void

    @State private var taps = 0

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 18, weight: .bold))
                .frame(width: 48, height: 48)
                .background(.white.opacity(enabled ? 0.12 : 0.04), in: .circle)
                .foregroundStyle(enabled ? .white : .white.opacity(0.25))
        }
        .buttonStyle(PressableButtonStyle())
        .disabled(!enabled)
        .simultaneousGesture(TapGesture().onEnded { if enabled { taps += 1 } })
        .sensoryFeedback(.impact(weight: .light), trigger: taps)
        .buttonRepeatBehavior(.enabled)
    }
}
