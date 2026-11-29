import SwiftUI

struct TarjetaOponente: View {
    @Bindable var juego: Juego
    
    var body: some View {
        HStack {
            Spacer()
            
            ZStack {
                // Sombra colorida de la tarjeta
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.70, green: 0.10, blue: 0.25))
                    .offset(y: 5)
                    .padding(.horizontal, 4)
                
                // Tarjeta principal
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 1.0, green: 0.80, blue: 0.82), Color(red: 1.0, green: 0.60, blue: 0.65)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(.white, lineWidth: 3)
                    )
                
                VStack(alignment: .center, spacing: 10) {
                    // Nombre del oponente
                    HStack(spacing: 6) {
                        Text(juego.oponente.icono)
                            .font(.title2)
                        Text(juego.oponente.nombre)
                            .font(.system(.title3, design: .rounded))
                            .fontWeight(.black)
                            .foregroundStyle(Color(red: 0.65, green: 0.05, blue: 0.20))
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 7)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.7))
                    )
                    
                    ZStack {
                        if juego.mostrandoOponente {
                            juego.oponente.personaje.vista()
                                .transition(.asymmetric(
                                    insertion: .scale.combined(with: .opacity),
                                    removal: .opacity
                                ))
                        } else {
                            ZStack {
                                Circle()
                                    .fill(Color.white.opacity(0.6))
                                    .frame(width: 200, height: 200)
                                Circle()
                                    .stroke(Color(red: 0.90, green: 0.30, blue: 0.45), lineWidth: 5)
                                    .frame(width: 200, height: 200)
                                
                                Text("?")
                                    .font(.system(size: 90, weight: .black, design: .rounded))
                                    .foregroundStyle(Color(red: 0.90, green: 0.30, blue: 0.45))
                            }
                            .transition(.opacity)
                        }
                    }
                    .animation(.snappy, value: juego.mostrandoOponente)
                    .frame(height: 210)
                }
                .padding(16)
            }
        }
        .padding(.horizontal, 20)
    }
}
