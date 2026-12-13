//
//  ContentView.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 12/12/2026.
//

import SwiftUI
import Combine

struct ContentView: View {
    @State private var isExpanded = false
    @State private var player = SpotifyPlayer()
    @State private var battery = BatteryMonitor()

    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    private let spotifyChanged = DistributedNotificationCenter.default()
        .publisher(for: Notification.Name("com.spotify.client.PlaybackStateChanged"))

    private var screen: NSScreen? { NSScreen.screens.first { $0.safeAreaInsets.top > 0 } }
    private var notchHeight: CGFloat { screen?.safeAreaInsets.top ?? 32 }
    private var notchWidth: CGFloat {
        guard let screen,
              let left = screen.auxiliaryTopLeftArea,
              let right = screen.auxiliaryTopRightArea else { return 200 }
        return screen.frame.width - left.width - right.width
    }

    private var width: CGFloat {
        if isExpanded { return 360 }
        if battery.showCharging { return notchWidth + 160 }
        return player.isPlaying ? notchWidth + 80 : notchWidth
    }

    var body: some View {
        UnevenRoundedRectangle(bottomLeadingRadius: 16, bottomTrailingRadius: 16)
            .fill(isExpanded || player.isPlaying || battery.showCharging ? Color.black : Color.black)
            .frame(width: width, height: isExpanded ? notchHeight + 120 : notchHeight)
            .overlay {
                if isExpanded {
                    ExpandedPlayerView(player: player).padding(.top, notchHeight)
                } else if battery.showCharging {
                    ChargingView(level: battery.level)
                } else if player.isPlaying {
                    CollapsedPlayerView(player: player)
                } 
            }
            .onHover { hovering in
                isExpanded = hovering
                if hovering { player.refresh() } else { player.isSeeking = false }
            }
            .onAppear { player.refresh() }
            .onAppear { battery.start() }
            .onReceive(spotifyChanged) { _ in player.refresh() }
            .onReceive(ticker) { _ in
                if isExpanded { player.tick() }
            }
            .animation(.spring(duration: 0.35, bounce: isExpanded ? 0.25 : 0), value: isExpanded)
            .animation(.spring(duration: 0.35, bounce: player.isPlaying ? 0.25 : 0), value: player.isPlaying)
            .animation(.spring(duration: 0.35, bounce: battery.showCharging ? 0.25 : 0), value: battery.showCharging)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}
