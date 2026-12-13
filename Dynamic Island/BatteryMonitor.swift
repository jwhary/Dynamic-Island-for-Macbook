//
//  BatteryMonitor.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import Foundation
import IOKit.ps
import Observation

@MainActor
@Observable
final class BatteryMonitor {
    var level = 0
    var showCharging = false
    private var isPluggedIn = false
    private var source: CFRunLoopSource?
    private var hideTask: Task<Void, Never>?

    func start() {
        guard source == nil else { return }
        isPluggedIn = read().pluggedIn

        source = IOPSNotificationCreateRunLoopSource({ context in
            guard let context else { return }
            let monitor = Unmanaged<BatteryMonitor>.fromOpaque(context).takeUnretainedValue()
            MainActor.assumeIsolated { monitor.update() }
        }, Unmanaged.passUnretained(self).toOpaque())?.takeRetainedValue()

        if let source { CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes) }
    }

    private func update() {
        let now = read()
        level = now.level

        if now.pluggedIn && !isPluggedIn {
            showCharging = true
            hideTask?.cancel()
            hideTask = Task {
                try? await Task.sleep(for: .seconds(3))
                if !Task.isCancelled { showCharging = false }
            }
        } else if !now.pluggedIn {
            showCharging = false
        }
        isPluggedIn = now.pluggedIn
    }

    private func read() -> (level: Int, pluggedIn: Bool) {
        let info = IOPSCopyPowerSourcesInfo().takeRetainedValue()
        let list = IOPSCopyPowerSourcesList(info).takeRetainedValue() as [CFTypeRef]
        guard let first = list.first,
              let details = IOPSGetPowerSourceDescription(info, first)?
                .takeUnretainedValue() as? [String: Any] else { return (0, false) }

        return (details[kIOPSCurrentCapacityKey] as? Int ?? 0,
                details[kIOPSPowerSourceStateKey] as? String == kIOPSACPowerValue)
    }
}
