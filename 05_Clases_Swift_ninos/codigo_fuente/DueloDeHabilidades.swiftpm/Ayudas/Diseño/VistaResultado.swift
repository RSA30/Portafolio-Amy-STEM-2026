import SwiftUI

struct VistaResultado: View {
    @Bindable var juego: Juego
    let resultado: ResultadoJuego
    let alReiniciar: () -> Void
    
    @State private var aparecer = false
    
    var body: some View {
        // Contenedor centrado con ancho máximo
        VStack(spacing: 20) {
            
            // Emoji grande
            Text(emojiResultado)
                .font(.system(size: 80))
                .scaleEffect(aparecer ? 1.0 : 0.3)
                .animation(.spring(response: 0.4, dampingFraction: 0.5).delay(0.1), value: aparecer)
            
            // Mensaje
            Text(textoResultado)
                .font(.system(size: 26, weight: .black, design: .rounded))
                .foregroundStyle(colorResultado)
                .multilineTextAlignment(.center)
                .scaleEffect(aparecer ? 1.0 : 0.7)
                .opacity(aparecer ? 1.0 : 0.0)
                .animation(.spring(response: 0.4, dampingFraction: 0.6).delay(0.2), value: aparecer)
            
            // Botón siguiente ronda — ancho fijo, no infinito
            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .fill(colorSombra)
                    .offset(y: 5)
                RoundedRectangle(cornerRadius: 18)
                    .fill(
                        LinearGradient(
                            colors: [colorResultado.opacity(0.9), colorResultado],
                            startPoint: .top, endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(.white.opacity(0.6), lineWidth: 2)
                    )
                Button(action: alReiniciar) {
                    Text("¡Siguiente ronda! →")
                        .font(.system(.headline, design: .rounded))
                        .fontWeight(.black)
                        .foregroundStyle(.white)
                        .padding(.vertical, 14)
                        .padding(.horizontal, 32)
                }
            }
            .fixedSize()  // el botón solo ocupa lo que necesita
            .opacity(aparecer ? 1.0 : 0.0)
            .animation(.easeOut.delay(0.35), value: aparecer)
        }
        .padding(.horizontal, 40)
        .padding(.vertical, 36)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 30)
                    .fill(colorResultado.opacity(0.25))
                    .offset(y: 6)
                RoundedRectangle(cornerRadius: 30)
                    .fill(.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 30)
                            .stroke(colorResultado, lineWidth: 4)
                    )
            }
        )
        // Ancho máximo para que no se estire en Mac
        .frame(maxWidth: 420)
        .transition(.move(edge: .bottom).combined(with: .opacity))
        .onAppear { aparecer = true }
    }
    
    var emojiResultado: String {
        switch resultado {
        case .gana: return "🏆"
        case .pierde: return "😅"
        case .empate: return "🤝"
        }
    }
    
    var textoResultado: String {
        switch resultado {
        case .gana: return juego.rondaGanadaFrase
        case .empate: return juego.rondaEmpateFrase
        case .pierde: return juego.rondaPerdidaFrase
        }
    }
    
    var colorResultado: Color {
        switch resultado {
        case .gana: return Color(red: 0.15, green: 0.70, blue: 0.35)
        case .pierde: return Color(red: 0.90, green: 0.25, blue: 0.35)
        case .empate: return Color(red: 0.95, green: 0.55, blue: 0.10)
        }
    }
    
    var colorSombra: Color {
        switch resultado {
        case .gana: return Color(red: 0.05, green: 0.45, blue: 0.20)
        case .pierde: return Color(red: 0.65, green: 0.10, blue: 0.18)
        case .empate: return Color(red: 0.70, green: 0.35, blue: 0.00)
        }
    }
}
