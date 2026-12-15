# Dynamic Island for Mac

An iPhone-style Dynamic Island for the MacBook notch, built with Swift and SwiftUI.

![The expanded island](screenshot.png)

## Features

- Album art and animated bars beside the notch while music plays
- Hover to expand
- Play, pause and skip controls
- Seekable progress bar
- Menu bar icon with Launch at Login and Quit
- Charging animation with battery percentage when you plug in
- Vertical volume slider for Spotify controll

## Requirements

- macOS 14 or later
- A MacBook with a notch (recommended)
- The Spotify desktop app
- Xcode

## Installation

1. Clone this repository.
2. Open `Dynamic Island.xcodeproj` in Xcode.
3. Under Signing & Capabilities, choose your own team.
4. Choose Product > Archive, then Distribute App > Custom > Copy App.
5. Move the app to your Applications folder and open it.
6. When asked, allow it to control Spotify.

## Known limitations

- The animated bars are decorative and don't react to the audio.

## Disclaimer

This is a personal project and isn't affiliated with or endorsed by Apple or Spotify. Dynamic Island and MacBook are trademarks of Apple Inc. Spotify is a trademark of Spotify AB.
