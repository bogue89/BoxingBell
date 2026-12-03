//
//  MacOSSoundPlayer.swift
//  PlatformKit
//

#if os(macOS)
import AudioToolbox
import Foundation

/// iOS system sound IDs don't exist on macOS, so this uses the built-in alert sounds.
@MainActor
public final class MacOSSoundPlayer: SoundPlaying {
    private var soundIDs: [SoundEffect: SystemSoundID] = [:]

    public init() {}

    public func play(_ effect: SoundEffect) {
        AudioServicesPlaySystemSound(soundID(for: effect))
    }

    private func soundID(for effect: SoundEffect) -> SystemSoundID {
        if let id = soundIDs[effect] { return id }
        var id: SystemSoundID = 0
        let url = URL(fileURLWithPath: "/System/Library/Sounds/\(Self.fileName(for: effect)).aiff")
        AudioServicesCreateSystemSoundID(url as CFURL, &id)
        soundIDs[effect] = id
        return id
    }

    private static func fileName(for effect: SoundEffect) -> String {
        switch effect {
        case .bell:    "Glass"
        case .tick:    "Tink"
        case .warning: "Ping"
        case .finish:  "Hero"
        }
    }
}

extension SoundPlaying where Self == MacOSSoundPlayer {
    /// The sound player for the current platform.
    public static var current: MacOSSoundPlayer { MacOSSoundPlayer() }
}
#endif
