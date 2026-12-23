//
//  SettingCard.swift
//  BoxingBell
//

import SwiftUI

struct SettingCard: View {
    let title: String
    let icon: String
    let tint: Color
    let value: String
    let onMinus: () -> Void
    let onPlus: () -> Void
    let canMinus: Bool
    let canPlus: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Label(title.uppercased(), systemImage: icon)
                    .font(.subheadline.weight(.bold))
                    .tracking(1)
                    .foregroundStyle(tint)
                Text(value)
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText())
                    .animation(.snappy, value: value)
            }
            Spacer()
            HStack(spacing: 12) {
                RoundButton(symbol: "minus", enabled: canMinus, action: onMinus)
                RoundButton(symbol: "plus", enabled: canPlus, action: onPlus)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 12)
        .background(.white.opacity(0.06), in: .rect(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .strokeBorder(.white.opacity(0.08))
        )
    }
}
