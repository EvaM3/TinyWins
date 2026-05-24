//
//  TinyWinsTheme.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI

enum TinyWinsTheme {
    static let background = LinearGradient(
        colors: [
            Color(red: 0.05, green: 0.06, blue: 0.18),
            Color(red: 0.13, green: 0.10, blue: 0.32),
            Color(red: 0.22, green: 0.16, blue: 0.42)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let glass = Color.white.opacity(0.10)
    static let stroke = Color.white.opacity(0.18)

    static let lilac = Color(red: 0.76, green: 0.68, blue: 1.0)
    static let firefly = Color(red: 1.0, green: 0.91, blue: 0.45)
    static let aqua = Color(red: 0.49, green: 0.83, blue: 0.98)
}
