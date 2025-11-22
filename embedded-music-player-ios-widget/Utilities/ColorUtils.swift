//
//  ColorUtils.swift
//  embedded-music-player-ios-widget
//
//  Created by Michael Li on 11/21/25.
//

import SwiftUI

extension Color {
    static let background = Color(r: 0x2E, g: 0x32, b: 0x40)
    static let selected = Color(r: 0x00, g: 0x4a, b: 0x77)
    static let bar = Color(r: 0x96, g: 0x98, b: 0x9f)
    static let bar2 = Color(r: 0x58, g: 0x5b, b: 0x66)

    init(r: UInt8, g: UInt8, b: UInt8) {
        self.init(
            red: Double(r) / 0xff,
            green: Double(g) / 0xff,
            blue: Double(b) / 0xff,
            opacity: 1.0
        )
    }
}

#Preview {
    ForEach([Color.background, Color.selected, Color.bar, Color.bar2], id: \.self) { color in
        HStack {
            Circle()
                .fill(color)
            Text(color.description)
        }
        .padding()
    }
}
