//
//  Dynamic_IslandApp.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 12/12/2026.
//

import SwiftUI

@main
struct Dynamic_IslandApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        MenuBarExtra("Dynamic Island", systemImage: "capsule.fill") {
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
    }
}
