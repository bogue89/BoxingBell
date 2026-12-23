//
//  SessionView.swift
//  BoxingBell
//

import SwiftUI
import PlatformKit

struct SessionView: View {
    let timer: RoundTimer
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            background

            VStack(spacing: 28) {
                topBar

                Spacer(minLength: 0)

                Text(timer.phase.title)
                    .font(.system(size: 34, weight: .black, design: .rounded))
                    .tracking(4)
                    .foregroundStyle(timer.phase.color)
                    .contentTransition(.opacity)

                ring

                roundDots

                Spacer(minLength: 0)

                if timer.phase == .done {
                    doneButton
                } else {
                    controls
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
        }
        .animation(.easeInOut(duration: 0.4), value: timer.phase)
        .onAppear { timer.start() }
        .onDisappear { timer.stop() }
        .sensoryFeedback(trigger: timer.hapticEvent) { _, event in event?.haptic.sensoryFeedback }
        .statusBarHiddenIfAvailable()
    }

    // MARK: Pieces

    private var background: some View {
        ZStack {
            Color.black
            RadialGradient(colors: [timer.phase.color.opacity(timer.isPaused ? 0.12 : 0.35), .clear],
                           center: .center, startRadius: 20, endRadius: 500)
        }
        .ignoresSafeArea()
    }

    private var topBar: some View {
        HStack {
            Button {
                timer.stop()
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 16, weight: .bold))
                    .frame(width: 44, height: 44)
                    .background(.white.opacity(0.1), in: .circle)
            }
            .buttonStyle(PressableButtonStyle())

            Spacer()

            if timer.phase == .fight || timer.phase == .rest {
                Text("ROUND \(timer.currentRound) / \(timer.rounds)")
                    .font(.system(.headline, design: .rounded).weight(.bold))
                    .tracking(1)
                    .monospacedDigit()
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(.white.opacity(0.1), in: .capsule)
                    .contentTransition(.numericText())
            }

            Spacer()
            Color.clear.frame(width: 44, height: 44)
        }
        .foregroundStyle(.white)
    }

    private var ring: some View {
        ZStack {
            Circle()
                .stroke(.white.opacity(0.08), lineWidth: 18)

            Circle()
                .trim(from: 0, to: 1 - timer.progress)
                .stroke(timer.phase.color.gradient,
                        style: StrokeStyle(lineWidth: 18, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(color: timer.phase.color.opacity(0.6), radius: 12)
                .animation(.linear(duration: 0.05), value: timer.progress)

            VStack(spacing: 6) {
                if timer.phase == .done {
                    Image(systemName: "trophy.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.yellow.gradient)
                    Text("\(timer.rounds) rounds done")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.secondary)
                } else {
                    Text(formatTime(timer.displaySeconds))
                        .font(.system(size: 84, weight: .heavy, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText(countsDown: true))
                        .animation(.snappy, value: timer.displaySeconds)
                        .opacity(timer.isPaused ? 0.45 : 1)

                    if timer.isPaused {
                        Text("PAUSED")
                            .font(.caption.weight(.bold))
                            .tracking(3)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .frame(maxWidth: 320)
        .aspectRatio(1, contentMode: .fit)
        .padding(.horizontal, 8)
    }

    private var roundDots: some View {
        HStack(spacing: 8) {
            ForEach(1...timer.rounds, id: \.self) { i in
                Capsule()
                    .fill(dotColor(for: i))
                    .frame(width: i == timer.currentRound && timer.phase == .fight ? 26 : 10,
                           height: 10)
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.7), value: timer.currentRound)
        .animation(.spring, value: timer.phase)
    }

    private func dotColor(for round: Int) -> Color {
        if timer.phase == .done || round < timer.currentRound { return Phase.fight.color }
        if round == timer.currentRound && timer.phase == .rest { return Phase.fight.color }
        if round == timer.currentRound && timer.phase == .fight { return .white }
        return .white.opacity(0.2)
    }

    private var controls: some View {
        HStack(spacing: 0) {
            Color.clear.frame(maxWidth: .infinity, maxHeight: 1)
            Button(action: timer.togglePause) {
                Image(systemName: timer.isPaused ? "play.fill" : "pause.fill")
                    .font(.system(size: 34, weight: .bold))
                    .contentTransition(.symbolEffect(.replace))
                    .frame(width: 96, height: 96)
                    .background(timer.phase.color, in: .circle)
                    .foregroundStyle(.white)
                    .shadow(color: timer.phase.color.opacity(0.5), radius: 16, y: 6)
            }
            .buttonStyle(PressableButtonStyle())

            Button(action: timer.skip) {
                Image(systemName: "forward.end.fill")
                    .font(.system(size: 20, weight: .bold))
                    .frame(width: 60, height: 60)
                    .background(.white.opacity(0.1), in: .circle)
                    .foregroundStyle(.white)
            }
            .buttonStyle(PressableButtonStyle())
            .frame(maxWidth: .infinity)
        }
    }

    private var doneButton: some View {
        Button {
            dismiss()
        } label: {
            Text("FINISH")
                .font(.system(size: 20, weight: .heavy, design: .rounded))
                .tracking(2)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(Phase.done.color, in: .rect(cornerRadius: 22))
                .foregroundStyle(.white)
        }
        .buttonStyle(PressableButtonStyle())
    }
}

#Preview {
    SessionView(timer: RoundTimer(rounds: 3, roundLength: 30, restLength: 10,
                                  soundPlayer: .current, screenAwakeKeeper: .current))
        .preferredColorScheme(.dark)
}
