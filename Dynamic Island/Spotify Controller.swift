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
}
