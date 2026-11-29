import SwiftUI

struct TarjetaJugador: View {
    @Bindable var juego: Juego
    @State var indiceSeleccionado: Int = 0
    @Binding var mostrarBotones: Bool
    
    var body: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.10, green: 0.55, blue: 0.35))
                    .offset(y: 5)
                    .padding(.horizontal, 4)
                
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.85, green: 1.0, blue: 0.80), Color(red: 0.60, green: 0.95, blue: 0.65)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(.white, lineWidth: 3)
                    )
                
                VStack(alignment: .center, spacing: 10) {
                    HStack(spacing: 6) {
                        Text(juego.jugador.icono)
                            .font(.title2)
                        Text(juego.jugador.nombre)
                            .font(.system(.title3, design: .rounded))
                            .fontWeight(.black)
                            .foregroundStyle(Color(red: 0.10, green: 0.45, blue: 0.25))
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 7)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.7))
                    )
                    
                    HStack(spacing: 16) {
                        BotonFlecha(sistemaImagen: "chevron.left") { cambiarPersonaje(haciaAtras: true) }
                            .opacity(mostrarBotones ? 1 : 0)
                        
                        juego.jugador.personaje.vista()
                        
                        BotonFlecha(sistemaImagen: "chevron.right") { cambiarPersonaje(haciaAtras: false) }
                            .opacity(mostrarBotones ? 1 : 0)
                    }
                }
                .padding(16)
            }
            
            Spacer()
        }
        .padding(.horizontal, 20)
    }
    
    func cambiarPersonaje(haciaAtras: Bool) {
        let total = juego.personajes.count
        if haciaAtras {
            indiceSeleccionado = (indiceSeleccionado == 0) ? total - 1 : indiceSeleccionado - 1
        } else {
            indiceSeleccionado = (indiceSeleccionado == total - 1) ? 0 : indiceSeleccionado + 1
        }
        juego.jugador.personaje = juego.personajes[indiceSeleccionado]
    }
}
