//
//  MainTabView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI

struct TinyWinsRootView: View {
    @AppStorage("hasSeenTinyWinsOnboarding") private var hasSeenOnboarding = false

    var body: some View {
        Group {
            if hasSeenOnboarding {
                MainTabView()
            } else {
                TinyWinsOnboardingView {
                    withAnimation(.easeInOut) {
                        hasSeenOnboarding = true
                    }
                }
            }
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "sparkles")
                }

            TimelineView()
                .tabItem {
                    Label("Timeline", systemImage: "list.bullet.rectangle")
                }

            MomentumView()
                .tabItem {
                    Label("Momentum", systemImage: "lightbulb")
                }
        }
        .tint(TinyWinsTheme.lilac)
    }
}
