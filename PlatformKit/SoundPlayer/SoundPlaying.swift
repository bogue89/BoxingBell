//
//  SoundPlaying.swift
//  PlatformKit
//

/// Plays short sound effects using the platform's audio APIs.
@MainActor
public protocol SoundPlaying {
    func play(_ effect: SoundEffect)
}
