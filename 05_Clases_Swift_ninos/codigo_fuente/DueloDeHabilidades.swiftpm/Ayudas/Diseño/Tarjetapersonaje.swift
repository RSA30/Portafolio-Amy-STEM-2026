import SwiftUI

struct TarjetaPersonaje: View {
    let personaje: Personaje
    let colores: (top: Color, bot: Color, sombra: Color)
    
    @State private var presionado = false
    
    var body: some View {
        ZStack {
            // Sombra colorida
            RoundedRectangle(cornerRadius: 22)
                .fill(colores.sombra)
                .offset(y: presionado ? 2 : 5)
            
            // Tarjeta
            RoundedRectangle(cornerRadius: 22)
                .fill(LinearGradient(
                    colors: [colores.top, colores.bot],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(Color.white.opacity(0.6), lineWidth: 2.5)
                )
                .offset(y: presionado ? 3 : 0)
            
            VStack(spacing: 10) {
                Image(personaje.imagen)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .aspectRatio(1, contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white, lineWidth: 3)
                    )
                    .shadow(color: .black.opacity(0.15), radius: 5, y: 3)
                
                Text(personaje.nombre)
                    .font(.system(size: 13, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 6)
                    .frame(maxWidth: .infinity)
                    .background(
                        Capsule()
                            .fill(Color.black.opacity(0.22))
                    )
            }
            .padding(12)
            .offset(y: presionado ? 3 : 0)
        }
        .scaleEffect(presionado ? 0.97 : 1.0)
        .animation(.spring(response: 0.2, dampingFraction: 0.6), value: presionado)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in presionado = true }
                .onEnded { _ in presionado = false }
        )
    }
}
