//
//  PlayPauseButton.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

struct DepressingButton: ButtonStyle {
    func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .animation(.interactiveSpring(duration: 0.3), value: configuration.isPressed)
            .scaleEffect(configuration.isPressed ? 0.9 : 1)
            .opacity(configuration.isPressed ? 0.5 : 1)
    }
}

struct PlayPauseButton: View {
    @Binding var playing: Bool

    var body: some View {
        Button {
            playing.toggle()
        } label: {
            ZStack {
                Circle()
                    .fill(Color.selected)
                Image(playing ? "pause" : "play")
                    .resizable()
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                
            }
            .frame(width: 72, height: 72)
        }
        .buttonStyle(DepressingButton())
    }
}

#Preview {
    PlayPauseButton(playing: .constant(true))
    PlayPauseButton(playing: .constant(false))
}
