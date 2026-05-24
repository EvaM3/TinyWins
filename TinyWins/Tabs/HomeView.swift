//
//  HomeView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \TinyWin.date, order: .reverse) private var wins: [TinyWin]

    @AppStorage("hasUnlockedTinyWins") private var hasUnlockedTinyWins = false

    @State private var winText = ""
    @State private var selectedCategory = "Self-Care"
    @State private var showMoment = false
    @State private var impactGlow = false
    @State private var lidGlow = false
    @State private var swirl = false
    @State private var flyingFirefly = false
    @State private var sparkleBurst = false
    @State private var showPaywall = false

    private let categories = ["Self-Care", "Health", "Learning", "Courage", "Productivity", "Joy"]

    private var todayWins: [TinyWin] {
        wins.filter { Calendar.current.isDateInToday($0.date) }
    }

    private var hasReachedFreeLimit: Bool {
        !hasUnlockedTinyWins && todayWins.count >= 3
    }

    var body: some View {
        ZStack {
            TinyWinsTheme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 26) {
                    header

                    FireflyJarView(
                        fireflyCount: todayWins.count,
                        size: 220,
                        impactGlow: impactGlow,
                        lidGlow: lidGlow,
                        swirl: swirl
                    )

                    Text(hasUnlockedTinyWins ? "\(todayWins.count) TinyWins today" : "\(todayWins.count) / 3 free TinyWins today")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.86))

                    inputCard

                    if showMoment || todayWins.count >= 3 {
                        TinyWinMomentCarousel()
                            .transition(.scale.combined(with: .opacity))
                    }

                    Spacer(minLength: 40)
                }
                .padding(.top, 28)
            }
        }
        .sheet(isPresented: $showPaywall) {
            TinyWinsPaywallView {
                hasUnlockedTinyWins = true
                showPaywall = false
            }
        }
    }

    private var header: some View {
        VStack(spacing: 8) {
            Text("TinyWins")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)

            Text("Small wins. Real momentum.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.72))
        }
    }

    private var inputCard: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("What’s your tiny win today?")
                .font(.headline)
                .foregroundStyle(.white)

            TextField("I took a walk, drank water, studied...", text: $winText)
                .textFieldStyle(.plain)
                .foregroundStyle(.white)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(.white.opacity(0.10))
                )

            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(categories, id: \.self) { category in
                        Button {
                            selectedCategory = category
                        } label: {
                            Text(category)
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 9)
                                .background(
                                    Capsule()
                                        .fill(selectedCategory == category ? TinyWinsTheme.lilac.opacity(0.34) : .white.opacity(0.10))
                                )
                        }
                    }
                }
            }

            Button {
                if hasReachedFreeLimit {
                    showPaywall = true
                } else {
                    saveWin()
                }
            } label: {
                Text(hasReachedFreeLimit ? "Unlock Unlimited TinyWins" : "Save TinyWin")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        TinyWinsTheme.lilac,
                                        TinyWinsTheme.aqua
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    )
            }
            .disabled(winText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            .opacity(winText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.45 : 1)

            if hasReachedFreeLimit {
                Text("You’ve used your 3 free TinyWins for today. Unlock unlimited wins forever.")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.65))
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 2)
            }
        }
        .padding(22)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(TinyWinsTheme.glass)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(TinyWinsTheme.stroke)
                )
        )
        .padding(.horizontal)
    }

    private func saveWin() {
        let trimmed = winText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let newWin = TinyWin(
            text: trimmed,
            category: selectedCategory,
            emoji: "✨"
        )

        modelContext.insert(newWin)
        winText = ""

        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)

        withAnimation(.easeOut(duration: 0.55)) {
            flyingFirefly = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.55)) {
                impactGlow = true
                sparkleBurst = true
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.95) {
            withAnimation {
                flyingFirefly = false
                impactGlow = false
                sparkleBurst = false
            }
        }

        if todayWins.count + 1 >= 3 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                withAnimation(.easeInOut(duration: 0.9)) {
                    lidGlow = true
                    swirl = true
                }

                withAnimation(.spring(response: 0.65, dampingFraction: 0.75).delay(0.25)) {
                    showMoment = true
                }
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation {
                    lidGlow = false
                    swirl = false
                }
            }
        }
    }
}
//import SwiftUI
//import SwiftData
//
//struct HomeView: View {
//    @Environment(\.modelContext) private var modelContext
//    @Query(sort: \TinyWin.date, order: .reverse) private var wins: [TinyWin]
//
//    @State private var winText = ""
//    @State private var selectedCategory = "Self-Care"
//    @State private var showMoment = false
//    @State private var impactGlow = false
//    @State private var lidGlow = false
//    @State private var swirl = false
//    @State private var flyingFirefly = false
//    @State private var sparkleBurst = false
//
//    private let categories = ["Self-Care", "Health", "Learning", "Courage", "Productivity", "Joy"]
//
//    private var todayWins: [TinyWin] {
//        wins.filter { Calendar.current.isDateInToday($0.date) }
//    }
//
//    var body: some View {
//        ZStack {
//            TinyWinsTheme.background.ignoresSafeArea()
//
//            ScrollView {
//                VStack(spacing: 26) {
//                    header
//
//                    FireflyJarView(fireflyCount: todayWins.count, size: 220)
//
//                    Text("\(todayWins.count) / 3 TinyWins today")
//                        .font(.headline)
//                        .foregroundStyle(.white.opacity(0.86))
//
//                    inputCard
//
//                    if showMoment || todayWins.count >= 3 {
//                        TinyWinMomentCarousel()
//                            .transition(.scale.combined(with: .opacity))
//                    }
//
//                    Spacer(minLength: 40)
//                }
//                .padding(.top, 28)
//            }
//        }
//    }
//
//    private var header: some View {
//        VStack(spacing: 8) {
//            Text("TinyWins")
//                .font(.largeTitle)
//                .fontWeight(.bold)
//                .foregroundStyle(.white)
//
//            Text("Small wins. Real momentum.")
//                .font(.subheadline)
//                .foregroundStyle(.white.opacity(0.72))
//        }
//    }
//
//    private var inputCard: some View {
//        VStack(alignment: .leading, spacing: 18) {
//            Text("What’s your tiny win today?")
//                .font(.headline)
//                .foregroundStyle(.white)
//
//            TextField("I took a walk, drank water, studied...", text: $winText)
//                .textFieldStyle(.plain)
//                .foregroundStyle(.white)
//                .padding()
//                .background(
//                    RoundedRectangle(cornerRadius: 18)
//                        .fill(.white.opacity(0.10))
//                )
//
//            ScrollView(.horizontal, showsIndicators: false) {
//                HStack {
//                    ForEach(categories, id: \.self) { category in
//                        Button {
//                            selectedCategory = category
//                        } label: {
//                            Text(category)
//                                .font(.caption)
//                                .fontWeight(.semibold)
//                                .foregroundStyle(.white)
//                                .padding(.horizontal, 14)
//                                .padding(.vertical, 9)
//                                .background(
//                                    Capsule()
//                                        .fill(selectedCategory == category ? TinyWinsTheme.lilac.opacity(0.34) : .white.opacity(0.10))
//                                )
//                        }
//                    }
//                }
//            }
//
//            Button {
//                saveWin()
//            } label: {
//                Text("Save TinyWin")
//                    .font(.headline)
//                    .foregroundStyle(.white)
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(
//                        Capsule()
//                            .fill(
//                                LinearGradient(
//                                    colors: [
//                                        TinyWinsTheme.lilac,
//                                        TinyWinsTheme.aqua
//                                    ],
//                                    startPoint: .leading,
//                                    endPoint: .trailing
//                                )
//                            )
//                    )
//            }
//            .disabled(winText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
//            .opacity(winText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.45 : 1)
//        }
//        .padding(22)
//        .background(
//            RoundedRectangle(cornerRadius: 30)
//                .fill(TinyWinsTheme.glass)
//                .overlay(
//                    RoundedRectangle(cornerRadius: 30)
//                        .stroke(TinyWinsTheme.stroke)
//                )
//        )
//        .padding(.horizontal)
//    }
//
//    private func saveWin() {
//        let trimmed = winText.trimmingCharacters(in: .whitespacesAndNewlines)
//        guard !trimmed.isEmpty else { return }
//
//        let newWin = TinyWin(
//            text: trimmed,
//            category: selectedCategory,
//            emoji: "✨"
//        )
//
//        modelContext.insert(newWin)
//        winText = ""
//
//        let generator = UINotificationFeedbackGenerator()
//        generator.notificationOccurred(.success)
//
//        withAnimation(.easeOut(duration: 0.55)) {
//            flyingFirefly = true
//        }
//
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
//            withAnimation(.spring(response: 0.35, dampingFraction: 0.55)) {
//                impactGlow = true
//                sparkleBurst = true
//            }
//        }
//
//        DispatchQueue.main.asyncAfter(deadline: .now() + 0.95) {
//            withAnimation {
//                flyingFirefly = false
//                impactGlow = false
//                sparkleBurst = false
//            }
//        }
//
//        if todayWins.count + 1 >= 3 {
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
//                withAnimation(.easeInOut(duration: 0.9)) {
//                    lidGlow = true
//                    swirl = true
//                }
//
//                withAnimation(.spring(response: 0.65, dampingFraction: 0.75).delay(0.25)) {
//                    showMoment = true
//                }
//            }
//
//            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                withAnimation {
//                    lidGlow = false
//                    swirl = false
//                }
//            }
//        }
//    }
//}
