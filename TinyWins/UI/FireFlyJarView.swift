//
//  FireFlyJarView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI

struct FireflyJarView: View {
    let fireflyCount: Int
    var size: CGFloat = 220
    var impactGlow: Bool = false
    var lidGlow: Bool = false
    var swirl: Bool = false

    @State private var animate = false
    @State private var breathe = false

    var body: some View {
        ZStack {
            ambientGlow

            jarBody

            jarInnerGlow

          //  jarNeck

            jarLid


            ForEach(0..<min(fireflyCount, 50), id: \.self) { index in
                FireflyDot(
                    index: index,
                    jarSize: size,
                    animate: animate,
                    swirl: swirl
                )
            }

            if swirl {
                SwirlTrailView(size: size)
                    .transition(.opacity)
            }
        }
        .frame(width: size, height: size + 36)
        .scaleEffect(impactGlow ? 1.025 : 1)
        .animation(.spring(response: 0.45, dampingFraction: 0.7), value: impactGlow)
        .animation(.easeInOut(duration: 0.8), value: lidGlow)
        .animation(.easeInOut(duration: 1.1), value: swirl)
        .onAppear {
            withAnimation(.easeInOut(duration: 2.8).repeatForever(autoreverses: true)) {
                animate = true
            }

            withAnimation(.easeInOut(duration: 3.4).repeatForever(autoreverses: true)) {
                breathe = true
            }
        }
    }

    private var ambientGlow: some View {
        Circle()
            .fill(
                RadialGradient(
                    colors: [
                        TinyWinsTheme.firefly.opacity(impactGlow ? 0.42 : 0.16),
                        TinyWinsTheme.lilac.opacity(impactGlow ? 0.20 : 0.08),
                        .clear
                    ],
                    center: .center,
                    startRadius: 8,
                    endRadius: size * 0.68
                )
            )
            .frame(width: size * 1.25, height: size * 1.25)
            .blur(radius: impactGlow ? 42 : 30)
            .scaleEffect(impactGlow ? 1.18 : breathe ? 1.06 : 0.98)
    }

    private var jarBody: some View {
        RoundedRectangle(cornerRadius: size * 0.20, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [
                        .white.opacity(0.16),
                        .white.opacity(0.07),
                        .white.opacity(0.11)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: size * 0.20, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [
                                .white.opacity(0.46),
                                TinyWinsTheme.lilac.opacity(0.28),
                                .white.opacity(0.16)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.4
                    )
            )
            .background(
                RoundedRectangle(cornerRadius: size * 0.20, style: .continuous)
                    .fill(TinyWinsTheme.aqua.opacity(0.04))
                    .blur(radius: 12)
            )
            .frame(width: size * 0.72, height: size)
            .shadow(color: .black.opacity(0.18), radius: 22, y: 14)
    }

    private var jarInnerGlow: some View {
        RoundedRectangle(cornerRadius: size * 0.18, style: .continuous)
            .fill(
                RadialGradient(
                    colors: [
                        TinyWinsTheme.firefly.opacity(fireflyCount > 0 ? 0.18 : 0.05),
                        TinyWinsTheme.lilac.opacity(0.08),
                        .clear
                    ],
                    center: .center,
                    startRadius: 4,
                    endRadius: size * 0.42
                )
            )
            .frame(width: size * 0.62, height: size * 0.82)
            .offset(y: size * 0.06)
            .blur(radius: 4)
            .allowsHitTesting(false)
    }


    private var jarLid: some View {
        RoundedRectangle(cornerRadius: size * 0.09, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [
                        lidGlow ? TinyWinsTheme.firefly.opacity(0.38) : .white.opacity(0.16),
                        lidGlow ? TinyWinsTheme.lilac.opacity(0.26) : .white.opacity(0.07)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: size * 0.09, style: .continuous)
                    .stroke(
                        lidGlow ? TinyWinsTheme.firefly.opacity(0.75) : .white.opacity(0.24),
                        lineWidth: 1.2
                    )
            )
            .frame(width: size * 0.50, height: size * 0.15)
            .shadow(
                color: TinyWinsTheme.firefly.opacity(lidGlow ? 0.85 : 0),
                radius: lidGlow ? 22 : 0
            )
            .offset(y: -size * 0.56)
    }

}

private struct FireflyDot: View {
    let index: Int
    let jarSize: CGFloat
    let animate: Bool
    let swirl: Bool

    private var baseX: CGFloat {
        CGFloat.randomStable(seed: index + 20, range: -55...55)
    }

    private var baseY: CGFloat {
        CGFloat.randomStable(seed: index + 40, range: -75...70)
    }

    private var swirlX: CGFloat {
        let angle = Double(index) * 0.75
        return CGFloat(cos(angle)) * CGFloat.randomStable(seed: index + 300, range: 22...62)
    }

    private var swirlY: CGFloat {
        let angle = Double(index) * 0.75
        return CGFloat(sin(angle)) * CGFloat.randomStable(seed: index + 400, range: 18...48) - 24
    }

    var body: some View {
        Circle()
            .fill(
                RadialGradient(
                    colors: [
                        .white.opacity(0.95),
                        TinyWinsTheme.firefly,
                        TinyWinsTheme.firefly.opacity(0.18)
                    ],
                    center: .center,
                    startRadius: 1,
                    endRadius: 8
                )
            )
            .frame(width: CGFloat.randomStable(seed: index, range: 6...11))
            .shadow(color: TinyWinsTheme.firefly.opacity(0.95), radius: animate ? 13 : 7)
            .offset(
                x: swirl ? swirlX : baseX,
                y: swirl ? swirlY : baseY
            )
            .scaleEffect(animate ? 1.18 : 0.82)
            .opacity(animate ? 1.0 : 0.55)
            .animation(
                .easeInOut(duration: Double.randomStable(seed: index, range: 1.4...2.8))
                    .repeatForever(autoreverses: true)
                    .delay(Double(index) * 0.05),
                value: animate
            )
            .animation(
                .spring(response: 0.75, dampingFraction: 0.72)
                    .delay(Double(index) * 0.015),
                value: swirl
            )
    }
}

private struct SwirlTrailView: View {
    let size: CGFloat

    @State private var rotate = false
    @State private var fade = false

    var body: some View {
        ZStack {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .trim(from: 0.08, to: 0.34)
                    .stroke(
                        TinyWinsTheme.firefly.opacity(0.18),
                        style: StrokeStyle(lineWidth: 2, lineCap: .round)
                    )
                    .frame(
                        width: size * CGFloat(0.36 + Double(index) * 0.10),
                        height: size * CGFloat(0.36 + Double(index) * 0.10)
                    )
                    .rotationEffect(.degrees(rotate ? 220 + Double(index * 40) : Double(index * 40)))
                    .opacity(fade ? 0.15 : 0.7)
            }
        }
        .offset(y: -size * 0.06)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.15)) {
                rotate = true
                fade = true
            }
        }
    }
}

extension CGFloat {
    static func randomStable(seed: Int, range: ClosedRange<CGFloat>) -> CGFloat {
        let value = abs(sin(Double(seed) * 12.9898) * 43758.5453)
        let fraction = value - floor(value)
        return range.lowerBound + CGFloat(fraction) * (range.upperBound - range.lowerBound)
    }
}

extension Double {
    static func randomStable(seed: Int, range: ClosedRange<Double>) -> Double {
        let value = abs(sin(Double(seed) * 12.9898) * 43758.5453)
        let fraction = value - floor(value)
        return range.lowerBound + fraction * (range.upperBound - range.lowerBound)
    }
}
