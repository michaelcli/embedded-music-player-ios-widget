//
//  PlayerView.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

@Observable
public class PlayerViewModel: PlaybackMetadataViewModelDelegate {
    var songs: [Song]
    
    // Current song
    var currentSongIndex: Int = 0
    var scrubberViewModel: ScrubberViewModel = ScrubberViewModel(totalDuration: 0)
    var playbackMetadataViewModel: PlaybackMetadataViewModel = PlaybackMetadataViewModel()
    
    public init(songs: [Song], currentSongIndex: Int = 0) {
        self.songs = songs
        self.currentSongIndex = currentSongIndex
        loadViewModelsAtCurrentSongIndex()
    }
    
    public func loadViewModelsAtCurrentSongIndex() {
        guard let currentSong else {
            scrubberViewModel = ScrubberViewModel(totalDuration: 0)
            playbackMetadataViewModel = PlaybackMetadataViewModel()
            return
        }
        scrubberViewModel = ScrubberViewModel(totalDuration: currentSong.duration)
        playbackMetadataViewModel = PlaybackMetadataViewModel(delegate: self)
    }
    
    public func skipToNext() {
        currentSongIndex += 1
        if currentSongIndex >= songs.count {
            currentSongIndex = 0
        }
        loadViewModelsAtCurrentSongIndex()
    }
    
    public func skipToPrevious() {
        currentSongIndex -= 1
        if currentSongIndex < 0 {
            currentSongIndex = songs.count - 1
        }
        loadViewModelsAtCurrentSongIndex()
    }
    
    public var currentSong: Song? {
        guard currentSongIndex >= 0 && currentSongIndex < songs.count else {
            return nil
        }
        return songs[currentSongIndex]
    }
}

struct PlayerView: View {
    @State private var viewModel: PlayerViewModel
    
    public init(songs: [Song]) {
        viewModel = PlayerViewModel(songs: songs)
    }
    
    var body: some View {
        VStack {
            SongDetailsView(song: viewModel.currentSong!)
            Spacer()
            ScrubberView(scrubberLength: 416, viewModel: $viewModel.scrubberViewModel)
            Spacer()
            PlaybackButtonRow(playbackViewModel: $viewModel.playbackMetadataViewModel)
        }
        .frame(width: 416, height: 233)
        .background(content: {
            RoundedRectangle(cornerRadius: 25, style: .circular)
                .fill(Color.background)
                .frame(width: 480, height: 297)
        })
        
    }
}

#Preview {
    PlayerView(songs: [
        Song(
            title: "Black Friday (pretty like the sun)",
            artistNames: ["Lost Frequencies", "Tom Odell"],
            thumbnailURL: "https://i.scdn.co/image/ab67616d0000b273a0fab1c9bdfc54357ddb89a6",
            duration: 311
        ),
        Song(
            title: "迷宫",
            artistNames: ["step.jad"],
            thumbnailURL: "https://i.ytimg.com/vi/aJHeYQ1CiKU/maxresdefault.jpg",
            duration: 217
        ),
        Song(
            title: "Sjonglerer",
            artistNames: ["Bausa"],
            thumbnailURL: "https://i.scdn.co/image/ab67616d0000b27381b093e7cf8fa9bf601f68ae",
            duration: 175
        ),
    ])
}
