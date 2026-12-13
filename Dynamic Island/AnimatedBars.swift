//
//  AnimatedBars.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import SwiftUI

struct AnimatedBars: View {
    var body: some View {
        BarsRepresentable().frame(width: 18, height: 16)
    }
}

private struct BarsRepresentable: NSViewRepresentable {
    func makeNSView(context: Context) -> BarsView { BarsView() }
    func updateNSView(_ nsView: BarsView, context: Context) {}
}

private final class BarsView: NSView {
    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        guard window != nil else { return }

        let root = CALayer()
        for (i, duration) in [0.45, 0.6, 0.38, 0.52].enumerated() {
            let bar = CALayer()
            bar.frame = CGRect(x: CGFloat(i) * 5, y: 0, width: 3, height: 16)
            bar.cornerRadius = 1.5
            bar.backgroundColor = NSColor.systemGreen.cgColor

            let bounce = CABasicAnimation(keyPath: "transform.scale.y")
            bounce.fromValue = 0.3
            bounce.toValue = 1.0
            bounce.duration = duration
            bounce.autoreverses = true
            bounce.repeatCount = .infinity
            bar.add(bounce, forKey: "bounce")

            root.addSublayer(bar)
        }
        layer = root
        wantsLayer = true
    }
}
