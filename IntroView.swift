//
//  IntroView.swift
//  proposal
//
//  Created by Moiz Masood on 2/12/26.
//

import SwiftUI

struct IntroView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 1.00, green: 0.90, blue: 0.95),
                    Color(red: 1.00, green: 0.97, blue: 0.99)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // ✅ Hearts ONLY on intro screen
            FallingHeartsView(heartCount: 16, spawnInterval: 0.18)

            VStack(spacing: 18) {
                Text("Riya, I have a question for you…")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)

                Text("ARE YOU READYYY??")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundStyle(.black.opacity(0.65))

                NavigationLink {
                    ValentineView()
                        .navigationBarBackButtonHidden(true)
                } label: {
                    Text("Okay… ask me 👀")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 26)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(red: 1.00, green: 0.30, blue: 0.50),
                                    Color(red: 1.00, green: 0.48, blue: 0.64)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.12), radius: 14, x: 0, y: 10)
                }
            }
            .padding(.horizontal, 22)
        }
    }
}

#Preview {
    NavigationStack {
        IntroView()
    }
}
