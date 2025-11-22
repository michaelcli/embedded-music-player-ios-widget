//
//  ContentView.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Hello, Roboto Regular!")
                .font(.custom("Roboto-Regular", size: 20))

            Text("Hello, Roboto SemiBold!")
                .font(.custom("Roboto-SemiBold", size: 20))
        }
    }
}

#Preview {
    ContentView()
}
