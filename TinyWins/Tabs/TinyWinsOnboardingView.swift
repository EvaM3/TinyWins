//
//  TinyWinsOnboardingView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI

struct TinyWinsOnboardingView: View {

    var onFinished: () -> Void = {}
    @State private var currentStep = 0
    @State private var fireflyCount = 0
    @State private var glow = false
    @State private var showMessage = false
    @State private var floatingParticles = false

    let winExamples = [
        "I got out of bed",
        "Drank water",
        "Went for a walk",
        "Answered one email",
        "Studied 10 minutes"
    ]

    var body: some View {

        ZStack {

            // Background
            LinearGradient(
                colors: [
                    Color(red: 0.02, green: 0.04, blue: 0.12),
                    Color(red: 0.04, green: 0.08, blue: 0.20),
                    Color(red: 0.01, green: 0.02, blue: 0.08)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // Floating ambient particles
            if floatingParticles {
                FireflyParticlesView()
            }

            VStack(spacing: 28) {

                Spacer()

                // Jar
                ZStack {

                    Circle()
                        .fill(
                            Color.orange.opacity(glow ? 0.22 : 0.08)
                        )
                        .frame(width: 300, height: 300)
                        .blur(radius: glow ? 60 : 30)
                        .animation(.easeInOut(duration: 1.2), value: glow)

                    FireflyJarView(
                        fireflyCount: fireflyCount,
                        size: 240,
                        impactGlow: glow,
                        lidGlow: glow,
                        swirl: true
                    )
                }

                // Headline
                VStack(spacing: 14) {

                    Text(headline)
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    Text(subheadline)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(.white.opacity(0.72))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                }

                Spacer()

                // Interactive Content
                contentSection

                Spacer()

                // Continue
                if currentStep >= 2 {

                    Button {

                        onFinished()

                    } label: {

                        Text("Continue")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [
                                        Color.orange,
                                        Color.yellow
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 22))
                            .shadow(color: .orange.opacity(0.5), radius: 20)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
        .onAppear {

            withAnimation(.easeInOut(duration: 4).repeatForever(autoreverses: true)) {
                floatingParticles = true
            }
        }
    }

    // MARK: - Dynamic Content

    @ViewBuilder
    var contentSection: some View {

        switch currentStep {

        case 0:

            VStack(spacing: 16) {

                Button {

                    addFirefly()

                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        withAnimation(.spring()) {
                            currentStep = 1
                        }
                    }

                } label: {

                    Text("I got out of bed")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 22))
                        .overlay(
                            RoundedRectangle(cornerRadius: 22)
                                .stroke(Color.white.opacity(0.12))
                        )
                }
                .padding(.horizontal, 30)
            }

        case 1:

            VStack(spacing: 14) {

                ForEach(winExamples.dropFirst(), id: \.self) { win in

                    Button {

                        addFirefly()

                        if fireflyCount >= 5 {

                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {

                                withAnimation(.spring(response: 0.8)) {
                                    currentStep = 2
                                }
                            }
                        }

                    } label: {

                        HStack {

                            Image(systemName: "sparkles")

                            Text(win)

                            Spacer()
                        }
                        .foregroundStyle(.white)
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.12))
                        )
                    }
                }
            }
            .padding(.horizontal, 26)

        default:

            VStack(spacing: 18) {

                Text("✨")
                    .font(.system(size: 54))

                Text("Your light grows.")
                    .font(.title.bold())
                    .foregroundStyle(.white)

                Text("Tiny wins create momentum.")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.72))
            }
            .transition(.opacity.combined(with: .scale))
        }
    }

    // MARK: - Headlines

    var headline: String {

        switch currentStep {

        case 0:
            return "Tiny steps matter."

        case 1:
            return "Wins add up."

        default:
            return "Your light grows."
        }
    }

    var subheadline: String {

        switch currentStep {

        case 0:
            return "Every small win counts."

        case 1:
            return "Progress isn’t always loud."

        default:
            return "Proof that you’re still moving forward."
        }
    }

    // MARK: - Firefly Logic

    func addFirefly() {

        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {

            fireflyCount += 1
            glow = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {

            withAnimation {
                glow = false
            }
        }
    }
}

// MARK: - Floating Particles

struct FireflyParticlesView: View {

    @State private var animate = false

    var body: some View {

        GeometryReader { geo in

            ZStack {

                ForEach(0..<22, id: \.self) { index in

                    Circle()
                        .fill(Color.orange.opacity(0.7))
                        .frame(width: 4, height: 4)
                        .blur(radius: 1)
                        .offset(
                            x: animate ? CGFloat.random(in: -180...180) : CGFloat.random(in: -120...120),
                            y: animate ? CGFloat.random(in: -350...350) : CGFloat.random(in: -250...250)
                        )
                        .animation(
                            .easeInOut(duration: Double.random(in: 4...9))
                            .repeatForever(autoreverses: true),
                            value: animate
                        )
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .onAppear {
            animate = true
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    TinyWinsOnboardingView()
}
