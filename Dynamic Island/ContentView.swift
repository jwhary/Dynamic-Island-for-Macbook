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
    @State private var track: [String] = []
    @State private var progress = 0.0
    @State private var isSeeking = false

    private let ticker = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private let spotifyChanged = DistributedNotificationCenter.default()
        .publisher(for: Notification.Name("com.spotify.client.PlaybackStateChanged"))

    var body: some View {
        UnevenRoundedRectangle(bottomLeadingRadius: 16, bottomTrailingRadius: 16)
            .fill(isExpanded ? Color.black : Color.black.opacity(0.01))
            .frame(width: isExpanded ? 360 : 200,
                   height: isExpanded ? 140 : 32)
            .overlay(alignment: .bottom) {
                if isExpanded { controls }
            }
            .onHover { hovering in
                isExpanded = hovering
                if hovering { refresh() }
                if !hovering { isSeeking = false }
            }
            .onReceive(spotifyChanged) { _ in refresh() }
            .onReceive(ticker) { _ in
                if isExpanded && !isSeeking { progress = SpotifyController.progress() }
            }
            .animation(.spring(duration: 0.35, bounce: 0.25), value: isExpanded)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }

    private var controls: some View {
        HStack(spacing: 14) {
            artwork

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
        .padding(.bottom, 8)
    }

    private var artwork: some View {
        AsyncImage(url: track.count > 2 ? URL(string: track[2]) : nil) { image in
            image.resizable().scaledToFill()
        } placeholder: {
            Color.white.opacity(0.1)
                .overlay(Image(systemName: "music.note"))
        }
        .frame(width: 70, height: 70)
        .clipShape(RoundedRectangle(cornerRadius: 12))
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
