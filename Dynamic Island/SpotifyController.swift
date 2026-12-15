//
//  Spotify Controller.swift
//  Dynamic Island
//
//  Created by Josh Harrison on 13/12/2026.
//

import Foundation

enum SpotifyController {
    static func playPause() {
        run("tell application \"Spotify\" to playpause")
    }

    static func isPlaying() -> Bool {
        let result = run("""
        if application "Spotify" is running then
            tell application "Spotify" to return player state as string
        end if
        """)
        return result?.stringValue == "playing"
    }

    @discardableResult
    private static func run(_ source: String) -> NSAppleEventDescriptor? {
        var error: NSDictionary?
        let result = NSAppleScript(source: source)?.executeAndReturnError(&error)
        if let error { print(error) }
        return result
    }
    
    static func next() { run("tell application \"Spotify\" to next track") }
    static func previous() { run("tell application \"Spotify\" to previous track") }

    static func currentTrack() -> [String] {
        let result = run("""
        if application "Spotify" is running then
            tell application "Spotify" to return (name of current track) & linefeed & (artist of current track) & linefeed & (artwork url of current track)
        end if
        """)
        return result?.stringValue?.components(separatedBy: "\n") ?? []
    }
    
    static func progress() -> Double {
        var error: NSDictionary?
        let result = progressScript?.executeAndReturnError(&error)
        guard let result, result.numberOfItems == 2,
              let position = result.atIndex(1)?.doubleValue,
              let duration = result.atIndex(2)?.doubleValue,
              duration > 0 else { return 0 }
        return min(position / (duration / 1000), 1)   // duration is in milliseconds
    }
    
    static func seek(to fraction: Double) {
        run("""
        if application "Spotify" is running then
            tell application "Spotify" to set player position to ((duration of current track) / 1000 * \(fraction))
        end if
        """)
    }
    
    private static let progressScript = NSAppleScript(source: """
    if application "Spotify" is running then
        tell application "Spotify" to return {player position, duration of current track}
    end if
    """)
    
    static func volume() -> Double {
        let result = run("""
        if application "Spotify" is running then
            tell application "Spotify" to return sound volume
        end if
        """)
        guard let result else { return 50 }
        return Double(result.int32Value)
    }

    static func setVolume(_ value: Double) {
        run("""
        if application "Spotify" is running then
            tell application "Spotify" to set sound volume to \(Int(value))
        end if
        """)
    }
}
