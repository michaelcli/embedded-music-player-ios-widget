//
//  ForwardRewindButtons.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

struct SkipNextButton: View {
    let skipAction: () -> Void
    
    var body: some View {
        Button {
            skipAction()
        } label: {
            Image("skip.next")
            .resizable()
            .frame(width: 30, height: 30)
        }
        .frame(width: 36, height: 36)
        .buttonStyle(DepressingButton())
    }
}

struct SkipPreviousButton: View {
    let skipAction: () -> Void
    
    var body: some View {
        Button {
            skipAction()
        } label: {
            Image("skip.previous")
            .resizable()
            .frame(width: 30, height: 30)
        }
        .frame(width: 36, height: 36)
        .buttonStyle(DepressingButton())
    }
}


#Preview {
    HStack {
        SkipPreviousButton {}
        SkipNextButton {}
    }
    .padding()
}
