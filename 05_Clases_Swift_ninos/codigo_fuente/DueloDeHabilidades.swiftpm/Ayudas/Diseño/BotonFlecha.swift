import SwiftUI

struct BotonFlecha: View {
    let sistemaImagen: String
    let accion: () -> Void
    @State private var presionado = false
    
    var body: some View {
        Button(action: {
            presionado = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { presionado = false }
            accion()
        }) {
            Image(systemName: sistemaImagen)
                .font(.system(size: 20, weight: .black))
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(
                    ZStack {
                        // Sombra de color (color drop shadow)
                        Circle()
                            .fill(Color(red: 0.85, green: 0.30, blue: 0.50))
                            .offset(y: presionado ? 1 : 4)
                        // Botón principal
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color(red: 1.0, green: 0.45, blue: 0.65), Color(red: 0.95, green: 0.30, blue: 0.55)],
                                    startPoint: .top, endPoint: .bottom
                                )
                            )
                            .offset(y: presionado ? 3 : 0)
                    }
                )
        }
        .scaleEffect(presionado ? 0.92 : 1.0)
        .animation(.spring(response: 0.2, dampingFraction: 0.5), value: presionado)
    } 
}
