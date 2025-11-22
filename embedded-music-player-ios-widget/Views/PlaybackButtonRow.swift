//
//  PlaybackButtonRow.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

protocol PlaybackMetadataViewModelDelegate {
    func skipToNext()
    
    func skipToPrevious()
    
    func play()
    
    func pause()
    
    func setRepeating(_ repeating: Bool)
}

@Observable
public class PlaybackMetadataViewModel {
    let delegate: PlaybackMetadataViewModelDelegate?
    
    var repeating: Bool {
        didSet {
            delegate?.setRepeating(repeating)
        }
    }
    
    var favorited: Bool
    
    var playing: Bool {
        didSet {
            if playing {
                delegate?.play()
            } else {
                delegate?.pause()
            }
        }
    }

    init(delegate: PlaybackMetadataViewModelDelegate? = nil, repeating: Bool = false, favorited: Bool = false, playing: Bool = false) {
        self.delegate = delegate
        self.repeating = repeating
        self.favorited = favorited
        self.playing = playing
    }
    
    func skipToNext() {
        delegate?.skipToNext()
    }
    
    func skipToPrevious() {
        delegate?.skipToPrevious()
    }
}

struct PlaybackButtonRow: View {
    @Binding var playbackViewModel: PlaybackMetadataViewModel

    var body: some View {
        HStack {
            RepeatButton(repeating: $playbackViewModel.repeating)
            Spacer()
            SkipPreviousButton { playbackViewModel.skipToPrevious() }
            Spacer()
            PlayPauseButton(playing: $playbackViewModel.playing)
            Spacer()
            SkipNextButton { playbackViewModel.skipToNext() }
            Spacer()
            FavoriteButton(favorited: $playbackViewModel.favorited)
        }
        .frame(width: 312, height: 72)
    }
}

#Preview {
    PlaybackButtonRow(playbackViewModel: .constant(PlaybackMetadataViewModel()))
}
