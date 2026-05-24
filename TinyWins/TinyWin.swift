//
//  TinyWin.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import Foundation
import SwiftData

@Model
final class TinyWin {
    var text: String
    var category: String
    var emoji: String
    var date: Date
    var isFavorite: Bool

    init(
        text: String,
        category: String = "Self-Care",
        emoji: String = "✨",
        date: Date = .now,
        isFavorite: Bool = false
    ) {
        self.text = text
        self.category = category
        self.emoji = emoji
        self.date = date
        self.isFavorite = isFavorite
    }
}
