//
//  TinyWinMomentCard.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI

struct TinyWinMoment: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let action: String
    let icon: String
}

struct TinyWinMomentCarousel: View {
    private let moments: [TinyWinMoment] = [
        TinyWinMoment(
            title: "Let the good feeling land.",
            message: "You showed up for yourself today.",
            action: "Play one song that lifts your mood.",
            icon: "music.note"
        ),
        TinyWinMoment(
            title: "Remember your strength.",
            message: "Three tiny wins are proof that momentum is growing.",
            action: "Think about a moment you felt proud of yourself.",
            icon: "sparkles"
        ),
        TinyWinMoment(
            title: "Give your mind a soft pause.",
            message: "You don’t need to rush past progress.",
            action: "Step outside for two minutes and breathe slowly.",
            icon: "leaf"
        ),
        TinyWinMoment(
            title: "Celebrate gently.",
            message: "Small progress deserves to be noticed.",
            action: "Make yourself a warm drink and enjoy it slowly.",
            icon: "cup.and.saucer.fill"
        ),
        TinyWinMoment(
            title: "Anchor this moment.",
            message: "Your effort counts, even when it feels small.",
            action: "Place your hand on your heart and take three calm breaths.",
            icon: "heart.fill"
        )
    ]

    var body: some View {
        VStack(spacing: 12) {
            TabView {
                ForEach(moments) { moment in
                    TinyWinMomentCard(moment: moment)
                        .padding(.horizontal, 18)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .frame(height: 320)

            Text("Swipe to choose your celebration")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.62))
        }
    }
}

struct TinyWinMomentCard: View {
    let moment: TinyWinMoment
    @State private var shimmer = false

    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: moment.icon)
                .font(.title2)
                .foregroundStyle(TinyWinsTheme.firefly)
                .padding(12)
                .background(
                    Circle()
                        .fill(TinyWinsTheme.firefly.opacity(0.16))
                )

            Text("✨ TinyWin Moment")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(TinyWinsTheme.firefly)

            Text(moment.title)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)

            Text(moment.message)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.78))
                .multilineTextAlignment(.center)

            Text(moment.action)
                .font(.headline)
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .background(
                    Capsule()
                        .fill(TinyWinsTheme.lilac.opacity(0.28))
                )
                .overlay {
                    LinearGradient(
                        colors: [
                            .clear,
                            .white.opacity(0.22),
                            .clear
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .rotationEffect(.degrees(25))
                    .offset(x: shimmer ? 260 : -260)
                    .animation(.easeInOut(duration: 1.3).delay(0.2), value: shimmer)
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                }
                .onAppear {
                    shimmer = true
                }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(.white.opacity(0.12))
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(.white.opacity(0.22), lineWidth: 1)
                )
        )
        .shadow(color: TinyWinsTheme.firefly.opacity(0.25), radius: 24)
    }
}
