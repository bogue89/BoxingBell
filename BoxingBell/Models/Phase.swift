//
//  Phase.swift
//  BoxingBell
//

import SwiftUI

enum Phase: Equatable {
    case getReady, fight, rest, done

    var title: String {
        switch self {
        case .getReady: "GET READY"
        case .fight:    "FIGHT"
        case .rest:     "REST"
        case .done:     "DONE"
        }
    }

    var color: Color {
        switch self {
        case .getReady: .orange
        case .fight:    Color(red: 0.95, green: 0.22, blue: 0.25)
        case .rest:     Color(red: 0.20, green: 0.80, blue: 0.50)
        case .done:     Color(red: 0.30, green: 0.55, blue: 1.00)
        }
    }
}
