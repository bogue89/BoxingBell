import SwiftUI

struct SetupView: View {
    @AppStorage("rounds") private var rounds = 3
    @AppStorage("roundLength") private var roundLength = 180
    @AppStorage("restLength") private var restLength = 15

    @State private var session: RoundTimer?

    private var totalSeconds: Int {
        RoundTimer.getReadyLength + rounds * roundLength + max(rounds - 1, 0) * restLength
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(white: 0.10), .black],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                header

                VStack(spacing: 14) {
                    SettingCard(title: "Rounds", icon: "repeat",
                                tint: .white,
                                value: "\(rounds)",
                                onMinus: { rounds = max(1, rounds - 1) },
                                onPlus: { rounds = min(20, rounds + 1) },
                                canMinus: rounds > 1, canPlus: rounds < 20)

                    SettingCard(title: "Round", icon: "flame.fill",
                                tint: Phase.fight.color,
                                value: formatTime(roundLength),
                                onMinus: { roundLength = max(15, roundLength - 15) },
                                onPlus: { roundLength = min(600, roundLength + 15) },
                                canMinus: roundLength > 15, canPlus: roundLength < 600)

                    SettingCard(title: "Rest", icon: "pause.circle.fill",
                                tint: Phase.rest.color,
                                value: formatTime(restLength),
                                onMinus: { restLength = max(0, restLength - 5) },
                                onPlus: { restLength = min(300, restLength + 5) },
                                canMinus: restLength > 0, canPlus: restLength < 300)
                }

                Spacer(minLength: 0)

                Label("Total \(formatTime(totalSeconds))", systemImage: "clock")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())
                    .animation(.snappy, value: totalSeconds)

                startButton
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
        }
        .fullScreenCover(item: $session) { timer in
            SessionView(timer: timer)
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            Image(systemName: "figure.boxing")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(Phase.fight.color)
            Text("BOX TIMER")
                .font(.system(size: 30, weight: .black, design: .rounded))
                .tracking(2)
            Spacer()
        }
        .padding(.top, 8)
    }

    private var startButton: some View {
        Button {
            Haptics.heavy()
            session = RoundTimer(rounds: rounds, roundLength: roundLength, restLength: restLength)
        } label: {
            Label("START", systemImage: "play.fill")
                .font(.system(size: 22, weight: .heavy, design: .rounded))
                .tracking(2)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(
                    LinearGradient(colors: [Phase.fight.color, Phase.fight.color.opacity(0.75)],
                                   startPoint: .top, endPoint: .bottom),
                    in: .rect(cornerRadius: 22)
                )
                .foregroundStyle(.white)
                .shadow(color: Phase.fight.color.opacity(0.5), radius: 16, y: 6)
        }
        .buttonStyle(PressableStyle())
    }
}

extension RoundTimer: Identifiable {
    var id: ObjectIdentifier { ObjectIdentifier(self) }
}

// MARK: - Components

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
                    .font(.caption.weight(.bold))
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
        .padding(18)
        .background(.white.opacity(0.06), in: .rect(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .strokeBorder(.white.opacity(0.08))
        )
    }
}

struct RoundButton: View {
    let symbol: String
    let enabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 18, weight: .bold))
                .frame(width: 48, height: 48)
                .background(.white.opacity(enabled ? 0.12 : 0.04), in: .circle)
                .foregroundStyle(enabled ? .white : .white.opacity(0.25))
        }
        .buttonStyle(PressableStyle())
        .disabled(!enabled)
        .simultaneousGesture(TapGesture().onEnded { if enabled { Haptics.tap() } })
        .buttonRepeatBehavior(.enabled)
    }
}

struct PressableStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

#Preview { SetupView().preferredColorScheme(.dark) }
