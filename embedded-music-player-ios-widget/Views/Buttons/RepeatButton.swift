//
//  RepeatButton.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

struct RepeatButton: View {
    @Binding var repeating: Bool

    var body: some View {
        Button {
            repeating.toggle()
        } label: {
            Image(repeating ? "repeat.on" : "repeat.off")
                .frame(width: 36, height: 36)
        }
        .buttonStyle(DepressingButton())
    }
}

#Preview {
    RepeatButton(repeating: .constant(false))
    RepeatButton(repeating: .constant(true))
}
