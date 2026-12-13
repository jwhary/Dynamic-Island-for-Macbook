//
//  Dynamic_IslandApp.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 12/12/2026.
//

import SwiftUI
import ServiceManagement

@main
struct DynamicIslandApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @State private var launchAtLogin = SMAppService.mainApp.status == .enabled

    var body: some Scene {
        MenuBarExtra("Dynamic Island", systemImage: "capsule.fill") {
            Toggle("Launch at Login", isOn: Binding(
                get: { launchAtLogin },
                set: { enable in
                    do {
                        if enable {
                            try SMAppService.mainApp.register()
                        } else {
                            try SMAppService.mainApp.unregister()
                        }
                    } catch {
                        print("Login item error: \(error)")
                    }
                    launchAtLogin = SMAppService.mainApp.status == .enabled
                }
            ))
            Divider()
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
    }
}
