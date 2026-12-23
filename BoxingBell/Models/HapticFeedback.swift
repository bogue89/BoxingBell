//
//  HapticFeedback.swift
//  BoxingBell
//

import SwiftUI

/// Haptics the timer asks for. Views play them with `.sensoryFeedback`,
/// which does nothing on platforms without haptics.
enum HapticFeedback: Equatable {
    case tap, heavy, success

    var sensoryFeedback: SensoryFeedback {
        switch self {
        case .tap:     .impact(weight: .light)
        case .heavy:   .impact(weight: .heavy)
        case .success: .success
        }
    }
}

/// A uniquely identified haptic, so repeating the same one still triggers feedback.
struct HapticEvent: Equatable {
    let haptic: HapticFeedback
    let id: Int
}
