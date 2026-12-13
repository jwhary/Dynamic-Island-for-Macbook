//
//  ChargingView.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import SwiftUI

struct ChargingView: View {
    let level: Int

    var body: some View {
        HStack {
            Text("Charging").foregroundStyle(.white)
            Spacer()
            Label("\(level)%", systemImage: "bolt.fill").foregroundStyle(.green)
        }
        .font(.caption.bold())
        .lineLimit(1)
        .padding(.horizontal, 12)
    }
}
