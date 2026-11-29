import SwiftUI

struct PersonajesVista: View {
    
    let misPersonajes = Personaje.todos
    
    let parejaColores: [(top: Color, bot: Color, sombra: Color)] = [
        (Color(red: 1.0, green: 0.80, blue: 0.35), Color(red: 1.0, green: 0.60, blue: 0.15), Color(red: 0.70, green: 0.35, blue: 0.00)),
        (Color(red: 0.65, green: 0.88, blue: 0.70), Color(red: 0.35, green: 0.78, blue: 0.48), Color(red: 0.10, green: 0.50, blue: 0.25)),
        (Color(red: 0.75, green: 0.65, blue: 1.00), Color(red: 0.55, green: 0.40, blue: 0.95), Color(red: 0.30, green: 0.10, blue: 0.70)),
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                FondoVista()
                
                GeometryReader { geo in
                    let ancho = geo.size.width
                    
#if os(macOS)
                    // Mac: valores fijos, siempre 2 columnas
                    let columnas = 2
                    let padding: CGFloat = 24
                    let spacing: CGFloat = 20
#else
                    // iPhone / iPad: proporcional al ancho real
                    let columnas = ancho > 500 ? 2 : 1
                    let padding = ancho * 0.05
                    let spacing = ancho * 0.04
#endif
                    
                    ScrollView {
                        VStack(spacing: 24) {
                            
                            Text("🦸 Personajes")
                                .font(.system(size: 30, weight: .black, design: .rounded))
                                .foregroundStyle(Color(red: 0.45, green: 0.10, blue: 0.65))
                                .padding(.horizontal, 22)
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
                                                    .stroke(Color(red: 0.85, green: 0.55, blue: 0.95), lineWidth: 4)
                                            )
                                    }
                                )
                                .padding(.top, 20)
                            
                            LazyVGrid(
                                columns: Array(repeating: GridItem(.flexible(), spacing: spacing), count: columnas),
                                spacing: spacing
                            ) {
                                ForEach(Array(misPersonajes.enumerated()), id: \.element.id) { i, personaje in
                                    let colores = parejaColores[i % parejaColores.count]
                                    NavigationLink {
                                        PersonajeVista(personaje: personaje)
                                    } label: {
                                        TarjetaPersonaje(personaje: personaje, colores: colores)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.horizontal, padding)
                            .padding(.bottom, 30)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
    }
}

#Preview {
    PersonajesVista()
}
