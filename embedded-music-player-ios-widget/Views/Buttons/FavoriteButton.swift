//
//  FavoriteButton.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

struct FavoriteButton: View {
    @Binding var favorited: Bool

    var body: some View {
        Button {
            favorited.toggle()
        } label: {
            Image(favorited ? "favorite.fill" : "favorite")
                .resizable()
                .frame(width: 24, height: 24)
        }
        .buttonStyle(DepressingButton())
        .frame(width: 36, height: 36)
    }
}

#Preview {
    FavoriteButton(favorited: .constant(true))
    FavoriteButton(favorited: .constant(false))
}
