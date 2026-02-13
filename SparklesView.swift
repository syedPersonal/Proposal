//
//  SparklesView.swift
//  proposal
//
//  Created by Moiz Masood on 2/12/26.
//

import SwiftUI

struct SparklesView: View {
    var maxParticles: Int = 18
    var spawnInterval: Double = 0.22

    @State private var particles: [Sparkle] = []
    @State private var timer: Timer?

    private let symbols = ["✨", "💖", "⭐️", "✶"]

    var body: some View {
        GeometryReader { geo in
            ZStack {
                ForEach(particles) { p in
                    Text(p.symbol)
                        .font(.system(size: p.size, weight: .bold, design: .rounded))
                        .opacity(0.35)
                        .position(x: p.x, y: p.y)
                        .rotationEffect(.degrees(p.rotation))
                        .onAppear { animate(id: p.id, in: geo.size) }
                }
            }
            .onAppear { start(in: geo.size) }
            .onDisappear {
                timer?.invalidate()
                timer = nil
                particles.removeAll()
            }
        }
        .allowsHitTesting(false)
    }

    private func start(in size: CGSize) {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: spawnInterval, repeats: true) { _ in
            guard particles.count < maxParticles else { return }
            let x = CGFloat.random(in: 0...max(1, size.width))
            let sparkle = Sparkle(
                x: x,
                y: -30,
                size: CGFloat.random(in: 14...26),
                rotation: Double.random(in: -30...30),
                duration: Double.random(in: 3.5...6.0),
                symbol: symbols.randomElement() ?? "✨"
            )
            particles.append(sparkle)
        }
    }

    private func animate(id: UUID, in size: CGSize) {
        guard let idx = particles.firstIndex(where: { $0.id == id }) else { return }
        let targetY = size.height + 40
        let drift = CGFloat.random(in: -50...50)

        withAnimation(.linear(duration: particles[idx].duration)) {
            particles[idx].y = targetY
            particles[idx].x = clamp(particles[idx].x + drift, 0, size.width)
            particles[idx].rotation += Double.random(in: -120...120)
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + particles[idx].duration) {
            particles.removeAll { $0.id == id }
        }
    }

    private func clamp(_ v: CGFloat, _ minV: CGFloat, _ maxV: CGFloat) -> CGFloat {
        max(minV, min(maxV, v))
    }

    struct Sparkle: Identifiable {
        let id = UUID()
        var x: CGFloat
        var y: CGFloat
        let size: CGFloat
        var rotation: Double
        let duration: Double
        let symbol: String
    }
}
