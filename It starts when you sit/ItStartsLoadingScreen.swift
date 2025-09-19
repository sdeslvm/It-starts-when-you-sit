import SwiftUI

// MARK: - Протоколы для расширяемости

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol BackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// MARK: - Новый современный экран загрузки

struct ItStartsLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    var progressPercentage: Int { Int(progress * 100) }
    @State private var animate = false

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "#1A2980"),
                    Color(hex: "#26D0CE"),
                    Color(hex: "#FFB75E"),
                    Color(hex: "#ED8F03")
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 32) {
                Text("Loading...")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: Color.black.opacity(0.18), radius: 4, y: 2)

                ModernLoadingWheel(progress: progress, animate: $animate)
                    .frame(width: 80, height: 80)
                    .padding(.bottom, 8)

                Text("\(progressPercentage)%")
                    .font(.system(size: 22, weight: .medium, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: Color.black.opacity(0.12), radius: 2, y: 1)
            }
        }
        .onAppear { animate = true }
    }
}

// MARK: - Красивое колесо загрузки с анимацией

struct ModernLoadingWheel: View {
    let progress: Double
    @Binding var animate: Bool

    var body: some View {
        ZStack {
            Circle()
                .stroke(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#26D0CE"),
                            Color(hex: "#FFB75E"),
                            Color(hex: "#ED8F03"),
                            Color(hex: "#1A2980")
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    ),
                    lineWidth: 10
                )
                .opacity(0.18)

            Circle()
                .trim(from: 0, to: CGFloat(progress))
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#26D0CE"),
                            Color(hex: "#FFB75E"),
                            Color(hex: "#ED8F03"),
                            Color(hex: "#1A2980")
                        ]),
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: Color(hex: "#26D0CE").opacity(0.5), radius: 8, x: 0, y: 0)
                .animation(.easeInOut(duration: 0.7), value: progress)

            // Анимированный бегунок
            GeometryReader { geo in
                let size = geo.size.width
                let angle = Double(progress) * 360.0 - 90.0
                let radius = size / 2
                let knobSize: CGFloat = 18

                Circle()
                    .fill(
                        RadialGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "#FFB75E"),
                                Color(hex: "#ED8F03"),
                                Color(hex: "#26D0CE").opacity(0.7)
                            ]),
                            center: .center,
                            startRadius: 0,
                            endRadius: knobSize
                        )
                    )
                    .frame(width: knobSize, height: knobSize)
                    .offset(x: radius * CGFloat(cos(angle * .pi / 180)) - knobSize/2,
                            y: radius * CGFloat(sin(angle * .pi / 180)) - knobSize/2)
                    .opacity(progress > 0.01 ? 1 : 0)
                    .shadow(color: Color(hex: "#ED8F03").opacity(0.5), radius: 6)
            }
        }
    }
}

// MARK: - Новый фон

struct ItStartsBackground: View, BackgroundProviding {
    func makeBackground() -> some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(hex: "#1A2980"),
                Color(hex: "#26D0CE"),
                Color(hex: "#FFB75E"),
                Color(hex: "#ED8F03")
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    var body: some View {
        makeBackground()
    }
}

// MARK: - Превью

#Preview("Modern") {
    ItStartsLoadingOverlay(progress: 0.45)
}

#Preview("Modern Full") {
    ItStartsLoadingOverlay(progress: 0.85)
        .previewInterfaceOrientation(.landscapeRight)
}
