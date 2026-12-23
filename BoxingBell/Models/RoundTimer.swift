//
//  RoundTimer.swift
//  BoxingBell
//

import Foundation
import Observation
import PlatformKit

/// Drives a boxing session: get ready → (fight → rest) × rounds → done.
/// Timing is based on wall-clock dates, so it stays accurate even if
/// the app is briefly backgrounded or the run loop stalls.
@Observable
final class RoundTimer {
    static let getReadyLength = 5

    let rounds: Int
    let roundLength: Int
    let restLength: Int

    private(set) var phase: Phase = .getReady
    private(set) var currentRound = 1
    private(set) var remaining: TimeInterval
    private(set) var isPaused = false
    /// Latest haptic event. Views play it with `.sensoryFeedback`.
    private(set) var hapticEvent: HapticEvent?

    private var phaseEnd = Date()
    private var lastAnnouncedSecond = Int.max
    private var ticker: Timer?
    private var hapticCount = 0
    @ObservationIgnored private let soundPlayer: any SoundPlaying
    @ObservationIgnored private let screenAwakeKeeper: any ScreenAwakeKeeping

    init(rounds: Int, roundLength: Int, restLength: Int,
         soundPlayer: some SoundPlaying, screenAwakeKeeper: some ScreenAwakeKeeping) {
        self.soundPlayer = soundPlayer
        self.screenAwakeKeeper = screenAwakeKeeper
        self.rounds = rounds
        self.roundLength = roundLength
        self.restLength = restLength
        self.remaining = TimeInterval(Self.getReadyLength)
    }

    var phaseDuration: TimeInterval {
        switch phase {
        case .getReady: TimeInterval(Self.getReadyLength)
        case .fight:    TimeInterval(roundLength)
        case .rest:     TimeInterval(restLength)
        case .done:     1
        }
    }

    /// 0 → 1 as the current phase elapses.
    var progress: Double {
        guard phase != .done else { return 1 }
        return min(max(1 - remaining / phaseDuration, 0), 1)
    }

    var displaySeconds: Int { Int(remaining.rounded(.up)) }

    // MARK: Controls

    func start() {
        phase = .getReady
        currentRound = 1
        phaseEnd = Date().addingTimeInterval(phaseDuration)
        remaining = phaseDuration
        isPaused = false
        screenAwakeKeeper.setScreenAwake(true)
        startTicker()
    }

    func togglePause() {
        guard phase != .done else { return }
        if isPaused {
            phaseEnd = Date().addingTimeInterval(remaining)
            isPaused = false
            startTicker()
        } else {
            isPaused = true
            ticker?.invalidate()
        }
        emit(.tap)
    }

    func skip() {
        guard phase != .done else { return }
        advance(from: Date())
        remaining = phase == .done ? 0 : phaseDuration
    }

    func stop() {
        ticker?.invalidate()
        ticker = nil
        screenAwakeKeeper.setScreenAwake(false)
    }

    // MARK: Engine

    private func startTicker() {
        ticker?.invalidate()
        let t = Timer(timeInterval: 0.05, repeats: true) { [weak self] _ in self?.tick() }
        RunLoop.main.add(t, forMode: .common)
        ticker = t
    }

    private func tick() {
        guard !isPaused, phase != .done else { return }
        let now = Date()
        remaining = phaseEnd.timeIntervalSince(now)

        // Catch up through any phases that elapsed (e.g. after backgrounding).
        while remaining <= 0 && phase != .done {
            advance(from: phaseEnd)
            remaining = phase == .done ? 0 : phaseEnd.timeIntervalSince(now)
        }

        // Countdown beeps for the last 3 seconds of each phase.
        let sec = displaySeconds
        if sec != lastAnnouncedSecond {
            lastAnnouncedSecond = sec
            if (1...3).contains(sec) && phase != .done {
                soundPlayer.play(.tick)
                emit(.tap)
            }
            // Classic 10-second warning near the end of a round.
            if phase == .fight && sec == 10 && roundLength > 20 {
                soundPlayer.play(.warning)
            }
        }
    }

    private func advance(from end: Date) {
        switch phase {
        case .getReady:
            phase = .fight
        case .fight:
            if currentRound < rounds {
                phase = restLength > 0 ? .rest : .fight
                if restLength == 0 { currentRound += 1 }
            } else {
                phase = .done
            }
        case .rest:
            currentRound += 1
            phase = .fight
        case .done:
            return
        }

        lastAnnouncedSecond = Int.max

        switch phase {
        case .fight:
            soundPlayer.play(.bell); emit(.heavy)
        case .rest:
            soundPlayer.play(.bell); emit(.success)
        case .done:
            soundPlayer.play(.finish); emit(.success)
            remaining = 0
            stop()
            return
        case .getReady:
            break
        }
        phaseEnd = end.addingTimeInterval(phaseDuration)
    }

    // MARK: Feedback

    private func emit(_ haptic: HapticFeedback) {
        hapticCount += 1
        hapticEvent = HapticEvent(haptic: haptic, id: hapticCount)
    }
}

extension RoundTimer: Identifiable {
    var id: ObjectIdentifier { ObjectIdentifier(self) }
}
