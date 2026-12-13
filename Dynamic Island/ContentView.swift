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
    @State private var isPlaying = false
    @State private var isSeeking = false
    @State private var progress = 0.0
    @State private var track: [String] = []

    private var screen: NSScreen? { NSScreen.screens.first { $0.safeAreaInsets.top > 0 } }
    private var notchHeight: CGFloat { screen?.safeAreaInsets.top ?? 32 }
    private var notchWidth: CGFloat {
        guard let screen,
              let left = screen.auxiliaryTopLeftArea,
              let right = screen.auxiliaryTopRightArea else { return 200 }
        return screen.frame.width - left.width - right.width
    }
    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    private let spotifyChanged = DistributedNotificationCenter.default()
        .publisher(for: Notification.Name("com.spotify.client.PlaybackStateChanged"))

    var body: some View {
        UnevenRoundedRectangle(bottomLeadingRadius: 16, bottomTrailingRadius: 16)
            .fill(isExpanded || isPlaying ? Color.black : Color.black.opacity(0.01))
            .frame(width: isExpanded ? 360 : (isPlaying ? notchWidth + 80 : notchWidth),
                   height: isExpanded ? notchHeight + 120 : notchHeight)
            .overlay {
                if isExpanded { controls.padding(.top, notchHeight) }
            }
            .overlay {
                if !isExpanded && isPlaying { collapsed }
            }
            .onHover { hovering in
                isExpanded = hovering
                if hovering { refresh() } else { isSeeking = false }
            }
            .onAppear { refresh() }
            .onReceive(spotifyChanged) { _ in refresh() }
            .onReceive(ticker) { _ in
                if isExpanded && isPlaying && !isSeeking { progress = SpotifyController.progress() }
            }
            .animation(.spring(duration: 0.35, bounce: isExpanded ? 0.25 : 0), value: isExpanded)
            .animation(.spring(duration: 0.35, bounce: isPlaying ? 0.25 : 0), value: isPlaying)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var collapsed: some View {
        HStack {
            artwork(size: 22, radius: 5)
            Spacer()
            AnimatedBars()
        }
        .padding(.horizontal, 10)
    }

    private var controls: some View {
        HStack(spacing: 14) {
            artwork(size: 70, radius: 12)

            VStack(spacing: 4) {
                Text(track.first ?? "Nothing playing").font(.headline)
                Text(track.count > 1 ? track[1] : " ").font(.caption).opacity(0.6)

                Slider(value: $progress, in: 0...1) { editing in
                    isSeeking = editing
                    if !editing { SpotifyController.seek(to: progress) }
                }
                .controlSize(.mini)
                .tint(.white)

                HStack(spacing: 24) {
                    button("backward.fill") { SpotifyController.previous() }
                    button(isPlaying ? "pause.fill" : "play.fill") {
                        SpotifyController.playPause()
                        isPlaying.toggle()
                    }
                    button("forward.fill") { SpotifyController.next() }
                }
            }
            .frame(maxWidth: .infinity)
        }
        .lineLimit(1)
        .foregroundStyle(.white)
        .padding(.horizontal, 20)
    }

    private func artwork(size: CGFloat, radius: CGFloat) -> some View {
        AsyncImage(url: track.count > 2 ? URL(string: track[2]) : nil) { image in
            image.resizable().scaledToFill()
        } placeholder: {
            Color.white.opacity(0.1)
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: radius))
    }

    private func button(_ symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.title2)
                .contentTransition(.symbolEffect(.replace))
                .frame(width: 40, height: 36)
        }
        .buttonStyle(.plain)
    }

    private func refresh() {
        isPlaying = SpotifyController.isPlaying()
        track = SpotifyController.currentTrack()
        progress = SpotifyController.progress()
    }
}
