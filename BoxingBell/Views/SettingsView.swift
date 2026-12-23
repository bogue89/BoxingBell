//
//  SettingsView.swift
//  BoxingBell
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    private let privacyPolicyURL = URL(string: "https://github.com/bogue89/BoxingBell/blob/main/PRIVACY.md")!

    var body: some View {
        NavigationStack {
            List {
                Link(destination: privacyPolicyURL) {
                    Label("Privacy Policy", systemImage: "hand.raised.fill")
                }
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    SettingsView()
        .preferredColorScheme(.dark)
}
