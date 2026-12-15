//
//  ExpandedPlayerView.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import SwiftUI

struct ExpandedPlayerView: View {
    @Bindable var player: SpotifyPlayer

    var body: some View {
        HStack(spacing: 14) {
            AlbumArtwork(url: player.artworkURL, size: 70, radius: 12)

            VStack(spacing: 4) {
                Text(player.title).font(.headline)
                Text(player.artist).font(.caption).opacity(0.6)

                Slider(value: $player.progress, in: 0...1) { editing in
                    player.isSeeking = editing
                    if !editing { SpotifyController.seek(to: player.progress) }
                }
                .controlSize(.mini)
                .tint(.white)

                HStack(spacing: 24) {
                    button("backward.fill") { SpotifyController.previous() }
                    button(player.isPlaying ? "pause.fill" : "play.fill") { player.playPause() }
                    button("forward.fill") { SpotifyController.next() }
                }
            }
            .frame(maxWidth: .infinity)

            VerticalVolumeSlider(value: $player.volume) { editing in
                player.isAdjustingVolume = editing
            }
            .onChange(of: player.volume) { _, newValue in
                if player.isAdjustingVolume { SpotifyController.setVolume(newValue) }
            }
        }
        .lineLimit(1)
        .foregroundStyle(.white)
        .padding(.horizontal, 20)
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
}
