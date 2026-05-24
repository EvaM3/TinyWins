//
//  SparkleBurstView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//
import SwiftUI

struct SparkleBurstView: View {
    @State private var burst = false

    var body: some View {
        ZStack {
            ForEach(0..<16, id: \.self) { index in
                Circle()
                    .fill(TinyWinsTheme.firefly)
                    .frame(width: CGFloat.randomStable(seed: index, range: 4...8))
                    .shadow(color: TinyWinsTheme.firefly, radius: 8)
                    .offset(
                        x: burst ? CGFloat.randomStable(seed: index + 80, range: -90...90) : 0,
                        y: burst ? CGFloat.randomStable(seed: index + 120, range: -90...90) : 0
                    )
                    .opacity(burst ? 0 : 1)
                    .scaleEffect(burst ? 0.3 : 1)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.75)) {
                burst = true
            }
        }
    }
}
