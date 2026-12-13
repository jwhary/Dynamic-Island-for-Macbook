//
//  ContentView.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 12/12/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var isExpanded = false
    @State private var isPlaying = false

    var body: some View {
        UnevenRoundedRectangle(bottomLeadingRadius: 16, bottomTrailingRadius: 16)
            .fill(isExpanded ? Color.black : Color.black.opacity(0.01))
            .frame(width: isExpanded ? 400 : 220,
                   height: isExpanded ? 120 : 32)
            .overlay(alignment: .bottom) {
                if isExpanded {
                    Button {
                        SpotifyController.playPause()
                        isPlaying.toggle()
                    } label: {
                        Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                            .font(.title)
                            .foregroundStyle(.white)
                            .contentTransition(.symbolEffect(.replace))
                            .frame(width: 40, height: 40)
                    }
                    .buttonStyle(.plain)
                    .padding(.bottom, 20)
                    .onAppear { isPlaying = SpotifyController.isPlaying() }
                }
            }
            .onHover { isExpanded = $0 }
            .animation(.spring(duration: 0.35, bounce: 0.25), value: isExpanded)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}
