//
//  SpotifyPlayer.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import Foundation
import Observation

@Observable
final class SpotifyPlayer {
    var isPlaying = false
    var isSeeking = false
    var progress = 0.0
    private var track: [String] = []

    var title: String { track.first ?? "Nothing playing" }
    var artist: String { track.count > 1 ? track[1] : " " }
    var artworkURL: URL? { track.count > 2 ? URL(string: track[2]) : nil }

    func refresh() {
        isPlaying = SpotifyController.isPlaying()
        track = SpotifyController.currentTrack()
        progress = SpotifyController.progress()
    }

    func tick() {
        if isPlaying && !isSeeking { progress = SpotifyController.progress() }
    }

    func playPause() {
        SpotifyController.playPause()
        isPlaying.toggle()
    }
}
