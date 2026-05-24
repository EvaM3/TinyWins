//
//  MomentumView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI
import SwiftData

struct MomentumView: View {
    @Query(sort: \TinyWin.date, order: .reverse) private var wins: [TinyWin]

    private let maxVisibleFireflies = 50

    private var visibleFireflyCount: Int {
        min(wins.count, maxVisibleFireflies)
    }

    private var weekWins: Int {
        let sevenDaysAgo = Calendar.current.date(byAdding: .day, value: -7, to: .now) ?? .now
        return wins.filter { $0.date >= sevenDaysAgo }.count
    }

    private var momentumLevel: String {
        switch wins.count {
        case 0:
            return "Waiting for your first spark"
        case 1..<5:
            return "First sparks"
        case 5..<15:
            return "Growing glow"
        case 15..<30:
            return "Beautiful momentum"
        case 30..<50:
            return "Firefly field"
        default:
            return "Radiant jar"
        }
    }

    var body: some View {
        ZStack {
            TinyWinsTheme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 28) {
                    VStack(spacing: 8) {
                        Text("Momentum")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)

                        Text("Every firefly is proof you kept going.")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.72))
                    }

                    FireflyJarView(fireflyCount: visibleFireflyCount, size: 280)

                    Text(momentumLevel)
                        .font(.headline)
                        .foregroundStyle(TinyWinsTheme.firefly)

                    if wins.count > maxVisibleFireflies {
                        Text("Your jar is glowing at full strength.")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.65))
                    }

                    HStack(spacing: 14) {
                        statCard(title: "Total Wins", value: "\(wins.count)")
                        statCard(title: "This Week", value: "\(weekWins)")
                    }
                    .padding(.horizontal)

                    Text("Tiny progress is still progress.")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.86))

                    Spacer(minLength: 30)
                }
                .padding(.top, 34)
            }
        }
    }

    private func statCard(title: String, value: String) -> some View {
        VStack(spacing: 8) {
            Text(value)
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            Text(title)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.white.opacity(0.10))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(.white.opacity(0.16))
                )
        )
    }
}
