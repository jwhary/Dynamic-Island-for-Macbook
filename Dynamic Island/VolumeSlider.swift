//
//  VolumeSlider.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 15/12/2026.
//

import SwiftUI

struct VerticalVolumeSlider: View {
    @Binding var value: Double   // 0...100
    var onEditingChanged: (Bool) -> Void

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottom) {
                Capsule().fill(.white.opacity(0.25))
                Capsule().fill(.white)
                    .frame(height: geo.size.height * value / 100)
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { drag in
                        onEditingChanged(true)
                        let fraction = 1 - drag.location.y / geo.size.height
                        value = min(max(fraction, 0), 1) * 100
                    }
                    .onEnded { _ in onEditingChanged(false) }
            )
        }
        .frame(width: 10, height: 70)
    }
}
