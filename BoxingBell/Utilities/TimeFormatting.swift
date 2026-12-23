//
//  TimeFormatting.swift
//  BoxingBell
//

import Foundation

/// Formats seconds as `m:ss`.
func formatTime(_ seconds: Int) -> String {
    String(format: "%d:%02d", seconds / 60, seconds % 60)
}
