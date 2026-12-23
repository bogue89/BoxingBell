//
//  SettingsView.swift
//  BoxingBell
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    private let buyMeACoffeeURL = URL(string: "https://buymeacoffee.com/bogue89")!

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Link(destination: buyMeACoffeeURL) {
                        Label("Buy Me a Coffee", systemImage: "cup.and.saucer.fill")
                    }
                } footer: {
                    Text("Enjoying Boxing Bell? A coffee helps keep it going.")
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
