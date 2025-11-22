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
    let duration: Double // Seconds

    init(title: String, artistNames: [String], thumbnailURL: String, duration: Double) {
        self.title = title
        self.artistNames = artistNames
        self.thumbnailURL = thumbnailURL
        self.duration = duration
    }
}

struct SongDetailsView: View {
    let song: Song

    var body: some View {
        HStack {
            AsyncImage(url: URL(string: song.thumbnailURL)) { image in
                image.resizable()
                    .scaledToFit()
                    .frame(width: 88, height: 88)
            } placeholder: {
                
            }
            
            Spacer()
            
            VStack(alignment: .leading) {
                Text(song.title)
                    .font(.custom("", fixedSize: 32))
                    .frame(width: 312, height: 32)
                
                Spacer()
                
                Text(song.artistNames.joined(separator: ", "))
                    .font(.custom("", fixedSize: 24))
                    .foregroundStyle(Color.bar2)
                    .frame(width: 312, height: 24)
            }
            .frame(width: 312, height: 66)
        }
        .frame(width: 416, height: 88)
    }
}

#Preview {
    SongDetailsView(song: Song(
        title: "Black Friday (pretty Like the Sun)",
        artistNames: ["Lost Frequencies", "Tom Odell"],
        thumbnailURL: "https://i.scdn.co/image/ab67616d0000b273a0fab1c9bdfc54357ddb89a6",
        duration: 311))
}
