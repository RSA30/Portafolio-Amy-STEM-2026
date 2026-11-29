import SwiftUI

struct FondoVista: View {
    @State private var animando = false
    
    // Estrellas decorativas fijas
    let estrellas: [(x: CGFloat, y: CGFloat, tamaño: CGFloat, color: Color, emoji: String)] = [
        (0.05, 0.08, 28, .yellow, "⭐️"),
        (0.90, 0.12, 22, .pink, "✨"),
        (0.15, 0.30, 18, .mint, "🌟"),
        (0.85, 0.35, 25, .orange, "⭐️"),
        (0.08, 0.60, 20, .yellow, "✨"),
        (0.92, 0.65, 18, .pink, "🌟"),
        (0.20, 0.82, 24, .orange, "⭐️"),
        (0.78, 0.88, 22, .mint, "✨"),
        (0.50, 0.05, 16, .yellow, "🌟"),
        (0.45, 0.95, 20, .pink, "⭐️"),
    ]
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Fondo degradado alegre
                LinearGradient(
                    colors: [
                        Color(red: 1.0, green: 0.92, blue: 0.60), // amarillo cálido
                        Color(red: 1.0, green: 0.72, blue: 0.55), // naranja durazno
                        Color(red: 0.95, green: 0.60, blue: 0.75), // rosa
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                
                // Círculos decorativos de fondo
                Circle()
                    .fill(Color.white.opacity(0.15))
                    .frame(width: 300, height: 300)
                    .offset(x: -geo.size.width * 0.3, y: -geo.size.height * 0.25)
                
                Circle()
                    .fill(Color.white.opacity(0.10))
                    .frame(width: 200, height: 200)
                    .offset(x: geo.size.width * 0.35, y: geo.size.height * 0.30)
                
                Circle()
                    .fill(Color(red: 0.98, green: 0.80, blue: 0.40).opacity(0.30))
                    .frame(width: 250, height: 250)
                    .offset(x: geo.size.width * 0.20, y: geo.size.height * 0.40)
                
                // Emojis flotantes decorativos
                ForEach(0..<estrellas.count, id: \.self) { i in
                    let e = estrellas[i]
                    Text(e.emoji)
                        .font(.system(size: e.tamaño))
                        .position(
                            x: e.x * geo.size.width,
                            y: e.y * geo.size.height
                        )
                        .rotationEffect(.degrees(animando ? 15 : -15))
                        .animation(
                            Animation.easeInOut(duration: Double.random(in: 1.5...2.5))
                                .repeatForever(autoreverses: true)
                                .delay(Double(i) * 0.2),
                            value: animando
                        )
                }
            }
            .ignoresSafeArea()
        }
        .ignoresSafeArea()
        .onAppear { animando = true }
    }
}

#Preview {
    FondoVista()
}
