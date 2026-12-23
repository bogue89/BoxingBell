//
//  SetupView.swift
//  BoxingBell
//

import SwiftUI
import PlatformKit

struct SetupView: View {
    @State private var soundPlayer: any SoundPlaying
    @State private var screenAwakeKeeper: any ScreenAwakeKeeping

    init(soundPlayer: some SoundPlaying, screenAwakeKeeper: some ScreenAwakeKeeping) {
        _soundPlayer = State(initialValue: soundPlayer)
        _screenAwakeKeeper = State(initialValue: screenAwakeKeeper)
    }

    @AppStorage("rounds") private var rounds = 3
    @AppStorage("roundLength") private var roundLength = 180
    @AppStorage("restLength") private var restLength = 15

    @State private var session: RoundTimer?
    @State private var showsSettings = false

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

                totalTime

                startButton
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 20)
        }
        .adaptiveFullScreenCover(item: $session) { timer in
            SessionView(timer: timer)
                .windowMinimumFrame(width: 420, height: 700)
        }
        .sheet(isPresented: $showsSettings) {
            SettingsView()
                .windowMinimumFrame(width: 360, height: 280)
        }
    }

    private var header: some View {
        HStack(spacing: 10) {
            Image(systemName: "figure.boxing")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(Phase.fight.color)
            Text("BOXING BELL")
                .font(.system(size: 30, weight: .black, design: .rounded))
                .tracking(2)
            Spacer()
            Button {
                showsSettings = true
            } label: {
                Image(systemName: "gearshape")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .frame(width: 44, height: 44)
                    .contentShape(.rect)
            }
            .buttonStyle(PressableButtonStyle())
            .accessibilityLabel("Settings")
        }
        .padding(.top, 8)
    }

    private var totalTime: some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            Label("TOTAL", systemImage: "clock")
                .tracking(1)
                .foregroundStyle(.secondary)
            Spacer()
            Text(formatTime(totalSeconds))
                .monospacedDigit()
                .foregroundStyle(.white)
                .contentTransition(.numericText())
                .animation(.snappy, value: totalSeconds)
        }
        .font(.system(size: 34, weight: .bold, design: .rounded))
        .accessibilityElement(children: .combine)
    }

    private var startButton: some View {
        Button {
            session = RoundTimer(rounds: rounds, roundLength: roundLength,
                                 restLength: restLength,
                                 soundPlayer: soundPlayer, screenAwakeKeeper: screenAwakeKeeper)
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
        .buttonStyle(PressableButtonStyle())
        .sensoryFeedback(.impact(weight: .heavy), trigger: session?.id) { _, new in new != nil }
    }
}

#Preview {
    SetupView(soundPlayer: .current, screenAwakeKeeper: .current)
        .preferredColorScheme(.dark)
}
