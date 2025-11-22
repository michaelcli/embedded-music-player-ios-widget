//
//  ContentView.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        PlayerView(songs: [
            Song(
                title: "Black Friday (pretty like the sun)",
                artistNames: ["Lost Frequencies", "Tom Odell", "Poppy InsertLastNameHere"],
                thumbnailURL: "https://i.scdn.co/image/ab67616d0000b273a0fab1c9bdfc54357ddb89a6",
                audioURL: "Amazing Grace",
                duration: 114
            ),
            Song(
                title: "迷宫",
                artistNames: ["step.jad"],
                thumbnailURL: "https://i.ytimg.com/vi/aJHeYQ1CiKU/maxresdefault.jpg",
                audioURL: "Bollywood Groove",
                duration: 150
            ),
            Song(
                title: "Sjonglerer",
                artistNames: ["Bausa"],
                thumbnailURL: "https://i.scdn.co/image/ab67616d0000b27381b093e7cf8fa9bf601f68ae",
                audioURL: "Lukewarm Banjo",
                duration: 32
            ),
        ])
    }
}

#Preview {
    ContentView()
}
