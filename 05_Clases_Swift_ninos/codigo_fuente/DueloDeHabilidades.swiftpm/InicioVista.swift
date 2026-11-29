import SwiftUI

struct InicioVista: View {
    
    @State private var bounce: CGFloat = 0
    @State private var girar: Double = 0
    @State private var aparecer = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                FondoVista()
                
                VStack(alignment: .center, spacing: 32) {
                    
                    // Título principal con estilo divertido
                    VStack(spacing: 4) {
                        Text("⚔️ Piedra, Papel")
                            .font(.system(size: 32, weight: .black, design: .rounded))
                            .foregroundStyle(Color(red: 0.55, green: 0.15, blue: 0.70))
                        Text("¡Héroes! 🦸")
                            .font(.system(size: 38, weight: .black, design: .rounded))
                            .foregroundStyle(Color(red: 0.90, green: 0.30, blue: 0.10))
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 14)
                    .background(
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(red: 0.55, green: 0.15, blue: 0.70).opacity(0.25))
                                .offset(y: 5)
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white.opacity(0.85))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color(red: 0.85, green: 0.55, blue: 0.95), lineWidth: 4)
                                )
                        }
                    )
                    .offset(y: bounce)
                    .onAppear {
                        withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                            bounce = -10
                        }
                    }
                    .scaleEffect(aparecer ? 1.0 : 0.5)
                    .opacity(aparecer ? 1.0 : 0.0)
                    .animation(.spring(response: 0.5, dampingFraction: 0.6), value: aparecer)
                    
                    // Logo con rotación suave
                    Image("LogoApp")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180, height: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(
                                    LinearGradient(
                                        colors: [.yellow, .orange, .pink, .purple],
                                        startPoint: .topLeading, endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 5
                                )
                        )
                        .shadow(color: .orange.opacity(0.4), radius: 15, y: 6)
                        .rotationEffect(.degrees(girar))
                        .onAppear {
                            withAnimation(.easeInOut(duration: 3.0).repeatForever(autoreverses: true)) {
                                girar = 5
                            }
                        }
                        .scaleEffect(aparecer ? 1.0 : 0.3)
                        .opacity(aparecer ? 1.0 : 0.0)
                        .animation(.spring(response: 0.6, dampingFraction: 0.5).delay(0.15), value: aparecer)
                    
                    // Botón JUGAR (primario)
                    BotonPrincipal(
                        texto: "¡A Jugar! 🎮",
                        colorTop: Color(red: 0.98, green: 0.55, blue: 0.10),
                        colorBot: Color(red: 0.90, green: 0.35, blue: 0.05),
                        colorSombra: Color(red: 0.65, green: 0.20, blue: 0.00),
                        retraso: 0.25
                    ) {
                        EquipoVista()
                    }
                    
                    // Botón PERSONAJES (secundario)
                    BotonPrincipal(
                        texto: "Ver Personajes 🦸‍♀️",
                        colorTop: Color(red: 0.55, green: 0.25, blue: 0.85),
                        colorBot: Color(red: 0.45, green: 0.15, blue: 0.75),
                        colorSombra: Color(red: 0.30, green: 0.05, blue: 0.55),
                        retraso: 0.35
                    ) {
                        PersonajesVista()
                    }
                }
                .padding(.horizontal, 30)
            }
        }
        .onAppear { aparecer = true }
    }
}

// MARK: - Componente auxiliar de botón

struct BotonPrincipal<Destino: View>: View {
    let texto: String
    let colorTop: Color
    let colorBot: Color
    let colorSombra: Color
    let retraso: Double
    @ViewBuilder let destino: () -> Destino
    
    @State private var aparecer = false
    @State private var presionado = false
    
    var body: some View {
        NavigationLink(destination: destino()) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(colorSombra)
                    .offset(y: presionado ? 2 : 6)
                
                RoundedRectangle(cornerRadius: 20)
                    .fill(LinearGradient(colors: [colorTop, colorBot], startPoint: .top, endPoint: .bottom))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.5), lineWidth: 2.5)
                    )
                    .offset(y: presionado ? 4 : 0)
                
                Text(texto)
                    .font(.system(size: 20, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.vertical, 14)
                    .offset(y: presionado ? 4 : 0)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 62)
        }
        .buttonStyle(PlainButtonStyle())
        .scaleEffect(aparecer ? 1.0 : 0.7)
        .opacity(aparecer ? 1.0 : 0.0)
        .animation(.spring(response: 0.45, dampingFraction: 0.6).delay(retraso), value: aparecer)
        .onAppear { aparecer = true }
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in withAnimation(.easeIn(duration: 0.08)) { presionado = true } }
                .onEnded { _ in withAnimation(.spring(response: 0.3)) { presionado = false } }
        )
    }
}

#Preview {
    InicioVista()
}
