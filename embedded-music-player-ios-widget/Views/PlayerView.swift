//
//  PlayerView.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

@Observable
public class PlayerViewModel: PlaybackMetadataViewModelDelegate, ScrubberViewModelDelegate {
    var songs: [Song]
    
    // Current song
    var currentSongIndex: Int = 0
    var currentPlayer: DownloadedAudioPlayer? = nil
    var scrubberViewModel: ScrubberViewModel = ScrubberViewModel(totalDuration: 0)
    var playbackMetadataViewModel: PlaybackMetadataViewModel = PlaybackMetadataViewModel()
    
    // Locally store favorite state, but in production this would be synced on the server side
    var favoriteStatusForSong: [String: Bool] = [:]
    
    public init(songs: [Song], currentSongIndex: Int = 0) {
        self.songs = songs
        self.currentSongIndex = currentSongIndex
        loadViewModelsAtCurrentSongIndex()
    }
    
    public func loadViewModelsAtCurrentSongIndex(automaticallyStart: Bool = false) {
        guard let currentSong else {
            scrubberViewModel = ScrubberViewModel(totalDuration: 0)
            playbackMetadataViewModel = PlaybackMetadataViewModel()
            return
        }
        scrubberViewModel = ScrubberViewModel(totalDuration: currentSong.duration, delegate: self)
        playbackMetadataViewModel = PlaybackMetadataViewModel(delegate: self)
        playbackMetadataViewModel.favorited = favoriteStatusForSong[currentSong.title, default: false]
        currentPlayer = DownloadedAudioPlayer(song: currentSong, scrubberViewModel: scrubberViewModel, playbackMetadataViewModel: playbackMetadataViewModel)

        if automaticallyStart {
            playbackMetadataViewModel.playing = true // If I have more time, I will make playbackMetadataViewModel listen to currentPlayer's rate so it can automatically update the playing state when the player starts/stops playing
            currentPlayer?.play()
        }
    }
    
    public func play() {
        currentPlayer?.play()
    }
    
    public func pause() {
        currentPlayer?.pause()
    }
    
    public func seek(to seconds: Double) async {
        await currentPlayer?.seek(to: seconds)
    }
    
    private func saveCurrentSongStatus() {
        guard let currentSong else { return }

        favoriteStatusForSong[currentSong.title] = playbackMetadataViewModel.favorited
    }
    
    public func skipToNext() {
        saveCurrentSongStatus()
        currentSongIndex += 1
        if currentSongIndex >= songs.count {
            currentSongIndex = 0
        }
        // Starting playing the new song automatically
        loadViewModelsAtCurrentSongIndex(automaticallyStart: true)
    }
    
    public func skipToPrevious() {
        saveCurrentSongStatus()
        currentSongIndex -= 1
        if currentSongIndex < 0 {
            currentSongIndex = songs.count - 1
        }
        // Starting playing the new song automatically
        loadViewModelsAtCurrentSongIndex(automaticallyStart: true)
    }
    
    func setRepeating(_ repeating: Bool) {
        currentPlayer?.repeating = repeating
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
