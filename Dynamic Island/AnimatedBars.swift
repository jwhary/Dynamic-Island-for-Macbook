//
//  AnimatedBars.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import SwiftUI

struct AnimatedBars: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30)) { context in
            let time = context.date.timeIntervalSinceReferenceDate
            HStack(spacing: 2) {
                ForEach(0..<4, id: \.self) { i in
                    Capsule()
                        .frame(width: 3, height: 5 + 11 * abs(sin(time * 4 + Double(i) * 1.7)))
                }
            }
            .frame(height: 16)
            .foregroundStyle(.green)
        }
    }
}
