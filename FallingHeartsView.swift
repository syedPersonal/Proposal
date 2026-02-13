//
//  FallingHeartsView.swift
//  proposal
//
//  Created by Moiz Masood on 2/12/26.
//

import SwiftUI

struct FallingHeartsView: View {
    var heartCount: Int = 20          // how many hearts on screen max
    var spawnInterval: Double = 0.10  // lower = more hearts
    var minSize: CGFloat = 10
    var maxSize: CGFloat = 22
    var minDuration: Double = 3.0
    var maxDuration: Double = 6.0

    @State private var hearts: [Heart] = []
    @State private var timer: Timer?

    var body: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(hearts) { heart in
                    Text("♥")
                        .font(.system(size: heart.size, weight: .bold, design: .rounded))
                        .foregroundStyle(heart.color.opacity(0.35))
                        .position(x: heart.x, y: heart.y)
                        .rotationEffect(.degrees(heart.rotation))
                        .onAppear {
                            animate(heartID: heart.id, in: geo.size)
                        }
                }
            }
            .onAppear {
                start(in: geo.size)
            }
            .onDisappear {
                timer?.invalidate()
                timer = nil
                hearts.removeAll()
            }
        }
        .allowsHitTesting(false) // so buttons still work
    }

    private func start(in size: CGSize) {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: spawnInterval, repeats: true) { _ in
            // cap heart count
            if hearts.count >= heartCount { return }

            let x = CGFloat.random(in: 0...max(1, size.width))
            let heart = Heart(
                x: x,
                y: -20,
                size: CGFloat.random(in: minSize...maxSize),
                rotation: Double.random(in: -25...25),
                duration: Double.random(in: minDuration...maxDuration),
                color: randomPink()
            )
            hearts.append(heart)
        }
    }

    private func animate(heartID: UUID, in size: CGSize) {
        guard let idx = hearts.firstIndex(where: { $0.id == heartID }) else { return }
        let targetY = size.height + 30

        // gentle sideways drift
        let drift = CGFloat.random(in: -40...40)

        withAnimation(.linear(duration: hearts[idx].duration)) {
            hearts[idx].y = targetY
            hearts[idx].x = clamp(hearts[idx].x + drift, 0, size.width)
            hearts[idx].rotation += Double.random(in: -80...80)
        }

        // remove after finished
        DispatchQueue.main.asyncAfter(deadline: .now() + hearts[idx].duration) {
            hearts.removeAll { $0.id == heartID }
        }
    }

    private func clamp(_ v: CGFloat, _ minV: CGFloat, _ maxV: CGFloat) -> CGFloat {
        max(minV, min(maxV, v))
    }

    private func randomPink() -> Color {
        let options: [Color] = [
            Color(red: 1.00, green: 0.30, blue: 0.50),
            Color(red: 1.00, green: 0.48, blue: 0.64),
            Color(red: 1.00, green: 0.70, blue: 0.80),
            Color(red: 0.95, green: 0.20, blue: 0.55)
        ]
        return options.randomElement() ?? .pink
    }

    struct Heart: Identifiable {
        let id = UUID()
        var x: CGFloat
        var y: CGFloat
        let size: CGFloat
        var rotation: Double
        let duration: Double
        let color: Color
    }
}

