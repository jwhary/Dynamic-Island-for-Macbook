//
//  AppDelegate.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 12/12/2026.
//

import AppKit
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    private var panel: NSPanel!

    func applicationDidFinishLaunching(_ notification: Notification) {
        panel = NSPanel(
            contentRect: NSRect(x: 0, y: 0, width: 400, height: 150),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = false
        panel.level = .statusBar
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        panel.contentView = NSHostingView(rootView: ContentView())

        // Prefer the screen with a notch
        let notched = NSScreen.screens.first { $0.safeAreaInsets.top > 0 }
        if let screen = notched ?? NSScreen.main {
            panel.setFrameOrigin(NSPoint(
                x: screen.frame.midX - panel.frame.width / 2,
                y: screen.frame.maxY - panel.frame.height
            ))
        }
        panel.orderFrontRegardless()
    }
}
