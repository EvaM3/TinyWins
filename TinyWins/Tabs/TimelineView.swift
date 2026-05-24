//
//  TimelineView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz


import SwiftUI
import SwiftData

struct TimelineView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \TinyWin.date, order: .reverse) private var wins: [TinyWin]

    var body: some View {
        ZStack {
            TinyWinsTheme.background.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Timeline")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .padding(.horizontal)

                    if wins.isEmpty {
                        emptyState
                    } else {
                        ForEach(wins) { win in
                            winCard(win)
                        }
                    }
                }
                .padding(.top, 28)
                .padding(.bottom, 40)
            }
            
        }
        
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "sparkles")
                .font(.largeTitle)
                .foregroundStyle(TinyWinsTheme.firefly)

            Text("No TinyWins yet")
                .font(.headline)
                .foregroundStyle(.white)

            Text("Your small victories will appear here.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.65))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 80)
        .padding(.horizontal)
    }

    private func winCard(_ win: TinyWin) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 12) {
                Text(win.emoji)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 8) {
                    Text(win.text)
                        .font(.headline)
                        .foregroundStyle(.white)

                    Text("\(win.category) • \(win.date.formatted(date: .abbreviated, time: .shortened))")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.65))
                }

                Spacer()
                
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                        win.isFavorite.toggle()
                    }
                } label: {
                    Image(systemName: win.isFavorite ? "star.fill" : "star")
                        .foregroundStyle(win.isFavorite ? TinyWinsTheme.firefly : .white.opacity(0.65))
                        .shadow(color: win.isFavorite ? TinyWinsTheme.firefly.opacity(0.8) : .clear, radius: 10)
                }
                
                .buttonStyle(.plain)

                Button {
                    deleteWin(win)
                } label: {
                    Image(systemName: "trash")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.7))
                        .padding(9)
                        .background(
                            Circle()
                                .fill(.white.opacity(0.10))
                        )
                }
                .buttonStyle(.plain)
            }
        }
        
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.white.opacity(0.10))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(.white.opacity(0.16))
                )
        )
        .padding(.horizontal)
    }

    private func deleteWin(_ win: TinyWin) {
        withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
            modelContext.delete(win)
        }
    }
    struct FireflySparkleMini: View {
        @State private var glow = false

        var body: some View {
            Circle()
                .fill(TinyWinsTheme.firefly)
                .frame(width: 8, height: 8)
                .shadow(color: TinyWinsTheme.firefly, radius: glow ? 16 : 6)
                .scaleEffect(glow ? 1.35 : 0.85)
                .opacity(glow ? 1 : 0.55)
                .onAppear {
                    withAnimation(.easeInOut(duration: 1.1).repeatForever(autoreverses: true)) {
                        glow = true
                    }
                }
        }
    }
}
