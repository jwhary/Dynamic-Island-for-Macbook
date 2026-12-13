//
//  CollapsedPlayerView.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import SwiftUI

struct CollapsedPlayerView: View {
    let player: SpotifyPlayer

    var body: some View {
        HStack {
            AlbumArtwork(url: player.artworkURL, size: 22, radius: 5)
            Spacer()
            AnimatedBars()
        }
        .padding(.horizontal, 10)
    }
}
