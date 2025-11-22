//
//  SongDetailsView.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

@Observable
public class Song {
    let title: String
    let artistNames: [String]
    let thumbnailURL: String
    let audioURL: String
    let duration: Double // Seconds

    init(title: String, artistNames: [String], thumbnailURL: String, audioURL: String, duration: Double) {
        self.title = title
        self.artistNames = artistNames
        self.thumbnailURL = thumbnailURL
        self.audioURL = audioURL
        self.duration = duration
    }
}

struct SongImageView: View {
    let song: Song
    
    @State private var pressed: Bool = false
    
    var body: some View {
        AsyncImage(url: URL(string: song.thumbnailURL)) { image in
            image.resizable()
                .scaledToFill()
                .frame(width: 88, height: 88)
                .clipped()
        } placeholder: {
            
        }
        .clipShape(RoundedRectangle(cornerRadius: 2))
        .scaleEffect(pressed ? 0.9 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: pressed)
        .onLongPressGesture(perform: {}) { pressingChanged in
            pressed.toggle()
        }
    }
}

struct SongDetailsView: View {
    let song: Song

    var body: some View {
        HStack {
            SongImageView(song: song)
            Spacer()
            
            VStack(alignment: .leading) {
                Text(song.title)
                    .font(.custom("Roboto-Medium", size: 24))
                    .frame(width: 312, height: 32, alignment: .leading)
                
                Spacer()
                
                Text(song.artistNames.joined(separator: ", "))
                    .font(.custom("Roboto-Regular", size: 18))
                    .foregroundStyle(Color.bar)
                    .frame(width: 312, height: 24, alignment: .leading)
            }
            .frame(width: 312, height: 66)
        }
        .frame(width: 416, height: 88)
    }
}

#Preview {
    SongDetailsView(song: Song(
        title: "Black Friday (pretty like the sun)",
        artistNames: ["Lost Frequencies", "Tom Odell"],
        thumbnailURL: "https://i.scdn.co/image/ab67616d0000b273a0fab1c9bdfc54357ddb89a6",
        audioURL: "",
        duration: 311))
}
