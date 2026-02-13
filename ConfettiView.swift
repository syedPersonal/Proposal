//
//  ConfettiView.swift
//  proposal
//
//  Created by Moiz Masood on 2/12/26.
//


import SwiftUI

struct ConfettiView: View {
    @State private var particles: [Particle] = []
    @State private var timer: Timer?

    var body: some View {
        GeometryReader { geo in
            Canvas { context, _ in
                for p in particles {
                    var path = Path()
                    path.addRoundedRect(
                        in: CGRect(x: p.x, y: p.y, width: p.size, height: p.size * 0.7),
                        cornerSize: CGSize(width: 2, height: 2)
                    )
                    context.fill(path, with: .color(p.color))
                }
            }
            .onAppear {
                spawn(in: geo.size)
                timer = Timer.scheduledTimer(withTimeInterval: 1/60, repeats: true) { _ in
                    step(in: geo.size)
                }

                // stop after a moment
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                    timer?.invalidate()
                    timer = nil
                }
            }
            .onDisappear {
                timer?.invalidate()
                timer = nil
            }
        }
        .allowsHitTesting(false)
    }

    private func spawn(in size: CGSize) {
        let colors: [Color] = [
            .init(red: 1.00, green: 0.30, blue: 0.50),
            .init(red: 1.00, green: 0.48, blue: 0.64),
            .init(red: 1.00, green: 0.82, blue: 0.86),
            .white,
            .yellow.opacity(0.9),
            .cyan.opacity(0.8)
        ]

        particles = (0..<240).map { _ in
            Particle(
                x: size.width / 2 + .random(in: -60...60),
                y: size.height / 3 + .random(in: -40...40),
                vx: .random(in: -5...5),
                vy: .random(in: -9 ... -5),
                g: .random(in: 0.18...0.26),
                size: .random(in: 6...12),
                color: colors.randomElement() ?? .pink,
                life: .random(in: 90...140)
            )
        }
    }

    private func step(in size: CGSize) {
        for i in particles.indices {
            particles[i].vy += particles[i].g
            particles[i].x += particles[i].vx
            particles[i].y += particles[i].vy
            particles[i].life -= 1
        }
        particles.removeAll { $0.life <= 0 || $0.y > size.height + 50 }
    }

    struct Particle: Identifiable {
        let id = UUID()
        var x: CGFloat
        var y: CGFloat
        var vx: CGFloat
        var vy: CGFloat
        var g: CGFloat
        var size: CGFloat
        var color: Color
        var life: Int
    }
}
