import SwiftUI

struct PersonajeVista: View {
    let personaje: Personaje
    
    var body: some View {
        ZStack {
            FondoVista()
            
            GeometryReader { geo in
                let ancho = geo.size.width
                let esCompacto = ancho < 600  // iPhone vs iPad/Mac
                
                ScrollView {
                    VStack(spacing: 24) {
                        
                        // Nombre
                        Text(personaje.nombre)
                            .font(.system(size: 26, weight: .black, design: .rounded))
                            .foregroundStyle(Color(red: 0.45, green: 0.10, blue: 0.65))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(Color(red: 0.55, green: 0.15, blue: 0.70).opacity(0.2))
                                        .offset(y: 4)
                                    RoundedRectangle(cornerRadius: 18)
                                        .fill(Color.white.opacity(0.85))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 18)
                                                .stroke(personaje.color, lineWidth: 4)
                                        )
                                }
                            )
                            .padding(.horizontal, 30)
                            .padding(.top, 20)
                        
                        // Imagen + Vence a: vertical en iPhone, horizontal en iPad/Mac
                        if esCompacto {
                            VStack(spacing: 16) {
                                imagenPersonaje(personaje: personaje, size: ancho * 0.55)
                                venceAVista(personaje: personaje, ancho: ancho - 60)
                            }
                            .padding(.horizontal, 30)
                        } else {
                            HStack(alignment: .top, spacing: 20) {
                                imagenPersonaje(personaje: personaje, size: min(ancho * 0.30, 220))
                                venceAVista(personaje: personaje, ancho: ancho * 0.50)
                            }
                            .padding(.horizontal, 30)
                        }
                        
                        // Historia
                        VStack(alignment: .leading, spacing: 12) {
                            Text("📖 HISTORIA")
                                .font(.system(size: 15, weight: .black, design: .rounded))
                                .foregroundStyle(personaje.color)
                                .frame(maxWidth: .infinity)
                            
                            ForEach(personaje.historia, id: \.self) { parrafo in
                                Text(parrafo)
                                    .font(.system(.body, design: .rounded))
                                    .lineSpacing(5)
                                    .multilineTextAlignment(.leading)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                        .padding(20)
                        .background(
                            ZStack {
                                RoundedRectangle(cornerRadius: 22)
                                    .fill(personaje.color.opacity(0.25))
                                    .offset(y: 5)
                                RoundedRectangle(cornerRadius: 22)
                                    .fill(Color.white.opacity(0.90))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 22)
                                            .stroke(personaje.color, lineWidth: 3)
                                    )
                            }
                        )
                        .padding(.horizontal, 30)
                        .padding(.bottom, 40)
                    }
                    .frame(maxWidth: 700)
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }
}

// MARK: - Subvistas auxiliares

private func imagenPersonaje(personaje: Personaje, size: CGFloat) -> some View {
    ZStack {
        RoundedRectangle(cornerRadius: 28)
            .fill(personaje.color.opacity(0.35))
            .offset(y: 6)
        Image(personaje.imagen)
            .resizable()
            .scaledToFill()
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: 28))
            .overlay(
                RoundedRectangle(cornerRadius: 28)
                    .stroke(personaje.color, lineWidth: 5)
            )
            .shadow(color: personaje.color.opacity(0.4), radius: 12, y: 5)
    }
    .frame(width: size + 6, height: size + 6)
}

private func venceAVista(personaje: Personaje, ancho: CGFloat) -> some View {
    let tamañoOponente: CGFloat = min(ancho / CGFloat(max(personaje.oponentesVencidos.count, 1)) - 20, 90)
    
    return ZStack {
        RoundedRectangle(cornerRadius: 22)
            .fill(Color(red: 1.0, green: 0.55, blue: 0.10).opacity(0.3))
            .offset(y: 5)
        RoundedRectangle(cornerRadius: 22)
            .fill(Color.white.opacity(0.90))
            .overlay(
                RoundedRectangle(cornerRadius: 22)
                    .stroke(Color(red: 1.0, green: 0.65, blue: 0.10), lineWidth: 3.5)
            )
        
        VStack(spacing: 10) {
            Text("💥 VENCE A:")
                .font(.system(size: 14, weight: .black, design: .rounded))
                .foregroundStyle(Color(red: 0.80, green: 0.35, blue: 0.00))
            
            HStack(spacing: 12) {
                ForEach(Array(personaje.oponentesVencidos)) { oponente in
                    VStack(spacing: 6) {
                        Image(oponente.imagen)
                            .resizable()
                            .scaledToFill()
                            .frame(width: tamañoOponente, height: tamañoOponente)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(oponente.color, lineWidth: 4))
                            .shadow(color: oponente.color.opacity(0.3), radius: 6)
                        
                        Text(oponente.nombre.components(separatedBy: ",").first ?? oponente.nombre)
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundStyle(.primary)
                            .multilineTextAlignment(.center)
                            .frame(width: tamañoOponente)
                    }
                }
            }
        }
        .padding(16)
    }
    .frame(maxWidth: ancho)
}

#Preview {
    PersonajeVista(personaje: Personaje.todos[0])
}
