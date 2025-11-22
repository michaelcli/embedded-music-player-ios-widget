//
//  PlaybackButtonRow.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

@Observable
class PlaybackMetadataViewModel {
    var repeating: Bool
    var favorited: Bool
    var playing: Bool

    init(repeating: Bool = false, favorited: Bool = false, playing: Bool = false) {
        self.repeating = repeating
        self.favorited = favorited
        self.playing = playing
    }
}

struct PlaybackButtonRow: View {
    @Binding var playbackViewModel: PlaybackMetadataViewModel

    var body: some View {
        HStack {
            RepeatButton(repeating: $playbackViewModel.repeating)
            Spacer()
            SkipPreviousButton {}
            Spacer()
            PlayPauseButton(playing: $playbackViewModel.playing)
            Spacer()
            SkipNextButton {}
            Spacer()
            FavoriteButton(favorited: $playbackViewModel.favorited)
        }
        .frame(width: 312, height: 72)
    }
}

#Preview {
    PlaybackButtonRow(playbackViewModel: .constant(PlaybackMetadataViewModel()))
}
