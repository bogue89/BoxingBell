//
//  IOSSoundPlayer.swift
//  PlatformKit
//

#if os(iOS)
import AudioToolbox

@MainActor
public final class IOSSoundPlayer: SoundPlaying {
    public init() {}

    public func play(_ effect: SoundEffect) {
        switch effect {
        case .bell:    AudioServicesPlayAlertSound(1013)
        case .tick:    AudioServicesPlaySystemSound(1057)
        case .warning: AudioServicesPlaySystemSound(1103)
        case .finish:  AudioServicesPlayAlertSound(1025)
        }
    }
}

extension SoundPlaying where Self == IOSSoundPlayer {
    /// The sound player for the current platform.
    public static var current: IOSSoundPlayer { IOSSoundPlayer() }
}
#endif
