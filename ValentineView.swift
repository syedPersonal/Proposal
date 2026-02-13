import SwiftUI
import WebKit

struct ValentineView: View {

    private let tapirGifURL = URL(string: "https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExdHVwNWphMDVsOHlnZHNyNjBuNnVnM3MyNDk1NHo2OHd3NXhrZTd1MyZlcD12MV9naWZzX3NlYXJjaCZjdD1n/YZOsKxJfmvzG0/giphy.gif")!
    private let babyCowGifURL = URL(string: "https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExZDV3cHR5YWdibGtucXd6Y3I1Y24yZHp6ZjE2eDh6cDliMGJ5d205byZlcD12MV9naWZzX3NlYXJjaCZjdD1n/GuTd5EmBELE9vy4oBo/giphy.gif")!

    @State private var didSayYes = false
    @State private var showConfetti = false

    @State private var noAttempts = 0
    @State private var noHasConvertedToYes = false
    @State private var noMorphProgress: CGFloat = 0 // 0 -> 1

    private let noMessages: [String] = [
        "No 🙃",
        "Are you sure? 🥺",
        "You’re breaking my heart 💔",
        "Think again… 😭",
        "Pls don’t do this 😩",
        "Ok but like… why 😔",
        "Last chance… 🫣",
        "Fine… I’ll ask again 😤"
    ]

    private var noLabelText: String {
        if noHasConvertedToYes { return "Yes 🥺" }
        return noMessages[min(noAttempts, noMessages.count - 1)]
    }

    var body: some View {
        GeometryReader { geo in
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

                SparklesView(maxParticles: 18, spawnInterval: 0.20)

                let topSize = min(geo.size.width * 0.7, 260)
                let cardWidth = min(geo.size.width * 0.92, 420)
                let playWidth = min(geo.size.width * 0.9, 360)

                let duoTotalWidth = min(geo.size.width * 0.92, 420)
                let eachGifWidth = (duoTotalWidth - 14) / 2
                let eachGifHeight = eachGifWidth * 0.75

                VStack(spacing: 14) {
                    
                    VStack(spacing: 14) {
                        
                        Image("Valentine")
                            .resizable()
                            .scaledToFill()
                            .frame(width: topSize, height: topSize)
                            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                    .stroke(Color.white.opacity(0.75), lineWidth: 6)
                            )
                            .shadow(color: .black.opacity(0.12), radius: 18, x: 0, y: 10)
                            .padding(.top, 6)
                        
                        Text("Will you be my Valentine? 💖")
                            .font(.system(size: 25, weight: .bold, design: .rounded))
                            .multilineTextAlignment(.center)
                        
                        // Buttons
                        ZStack {
                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                .fill(.white.opacity(0.6))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                                        .stroke(.white.opacity(0.75), lineWidth: 1)
                                )
                            
                            HStack(spacing: 18) {
                                
                                // YES grows as No is pressed
                                Button {
                                    triggerYes()
                                } label: {
                                    Text("Yes 😌")
                                        .font(.system(size: 20, weight: .bold, design: .rounded))
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 34)
                                        .padding(.vertical, 18)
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
                                        .shadow(color: Color(red: 1.00, green: 0.30, blue: 0.50).opacity(0.30),
                                                radius: 16, x: 0, y: 12)
                                }
                                .scaleEffect(1.0 + min(CGFloat(noAttempts) * 0.22, 1.4))
                                .animation(.spring(response: 0.35, dampingFraction: 0.65), value: noAttempts)
                                
                                // NO stays put, only text/visuals change
                                if !didSayYes {
                                    Button {
                                        handleNoTap()
                                    } label: {
                                        Text(noLabelText)
                                            .font(.system(size: 18, weight: .bold, design: .rounded))
                                            .foregroundStyle(noMorphProgress > 0.5 ? .white : .black.opacity(0.78))
                                            .padding(.horizontal, 26)
                                            .padding(.vertical, 16)
                                            .background(
                                                ZStack {
                                                    Capsule().fill(Color.white.opacity(0.92))
                                                    Capsule()
                                                        .fill(
                                                            LinearGradient(
                                                                colors: [
                                                                    Color(red: 1.00, green: 0.30, blue: 0.50),
                                                                    Color(red: 1.00, green: 0.48, blue: 0.64)
                                                                ],
                                                                startPoint: .topLeading,
                                                                endPoint: .bottomTrailing
                                                            )
                                                        )
                                                        .opacity(noMorphProgress)
                                                }
                                            )
                                            .clipShape(Capsule())
                                            .shadow(color: .black.opacity(0.10), radius: 12, x: 0, y: 8)
                                    }
                                }
                            }
                        }
                        .frame(width: playWidth, height: 190)
                        .shadow(color: .black.opacity(0.10), radius: 18, x: 0, y: 10)
                        .padding(.top, 2)
                        
                        if didSayYes {
                            VStack(spacing: 8) {
                                Text("YAYYY SOO EXCITED!! 🎉")
                                    .font(.system(size: 22, weight: .bold, design: .rounded))
                                Text("Be Ready 7 PM Friday!!!")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundStyle(.black.opacity(0.7))
                            }
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                    }
                    .padding(.vertical, 16)
                    .padding(.horizontal, 16)
                    .frame(width: cardWidth)
                    .background(.white.opacity(0.55))
                    .overlay(
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .stroke(.white.opacity(0.75), lineWidth: 1)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                    .shadow(color: .black.opacity(0.12), radius: 22, x: 0, y: 14)
                    
                    Spacer(minLength: 8)
                    
                    // Show tapir before YES, baby cow after YES
                    if didSayYes {
                        GIFView(url: babyCowGifURL)
                            .frame(width: min(geo.size.width * 0.6, 240),
                                   height: min(geo.size.width * 0.8, 260) * 0.8)
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .stroke(.white.opacity(0.75), lineWidth: 4)
                            )
                            .shadow(color: .black.opacity(0.12), radius: 16, x: 0, y: 12)
                            .transition(.scale.combined(with: .opacity))
                            .padding(.bottom, 18)
                        
                    } else {
                        GIFView(url: tapirGifURL)
                            .frame(width: min(geo.size.width * 0.6, 240),
                                   height: min(geo.size.width * 0.6, 240) * 0.75)
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                    .stroke(.white.opacity(0.75), lineWidth: 4)
                            )
                            .shadow(color: .black.opacity(0.10), radius: 14, x: 0, y: 10)
                            .padding(.bottom, 18)
                    }
                }


                if showConfetti {
                    ConfettiView()
                        .ignoresSafeArea()
                        .transition(.opacity)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    // MARK: - Actions

    private func triggerYes() {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
            didSayYes = true
            showConfetti = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            showConfetti = false
        }
    }

    private func handleNoTap() {
        // If it already became "Yes", tapping should accept
        if noHasConvertedToYes {
            triggerYes()
            return
        }

        noAttempts += 1

        // When reaching final message, slowly morph No into Yes visually
        let isFinal = (noAttempts >= noMessages.count - 1)
        if isFinal {
            withAnimation(.easeInOut(duration: 1.2)) {
                noMorphProgress = 1.0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                    noHasConvertedToYes = true
                }
            }
        }
    }
}

// MARK: - GIF View (WKWebView)
struct GIFView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.isOpaque = false
        webView.backgroundColor = .clear
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        let html = """
        <html>
          <head>
            <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
            <style>
              html, body { margin:0; padding:0; background:transparent; height:100%; width:100%; }
              img { width:100%; height:100%; object-fit:cover; }
            </style>
          </head>
          <body>
            <img src="\(url.absoluteString)" />
          </body>
        </html>
        """
        uiView.loadHTMLString(html, baseURL: nil)
    }
}
