import SwiftUI 

struct IconGridPicker: View {
    @Binding var selection: String
    
    let iconos = [
        "🍕", "🎨", "🌺", "🎹", "🦄", "🎸",
        "🦖", "🚀", "🛸", "🎮", "🚗", "👾",
        "🌈", "⚽️", "🐶", "🐱", "🐹", "🦁",
        "🐰", "🦊", "🐻", "🐼", "🐻‍❄️", "🐨",
    ]
    
    let coloresSeleccion: [Color] = [
        .red, .orange, Color(red: 0.95, green: 0.75, blue: 0.10),
        .green, .mint, .teal, .cyan, .blue, .indigo, .purple, .pink
    ]
    
    let columnas = Array(repeating: GridItem(.flexible(), spacing: 8), count: 6)
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columnas, spacing: 8) {
                ForEach(iconos, id: \.self) { icono in
                    ZStack {
                        if selection == icono {
                            // Sombra colorida
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color(red: 1.0, green: 0.55, blue: 0.10))
                                .offset(y: 4)
                            // Fondo seleccionado
                            RoundedRectangle(cornerRadius: 14)
                                .fill(
                                    LinearGradient(
                                        colors: [Color(red: 1.0, green: 0.75, blue: 0.15), Color(red: 1.0, green: 0.55, blue: 0.10)],
                                        startPoint: .top, endPoint: .bottom
                                    )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(.white, lineWidth: 3)
                                )
                        } else {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.white.opacity(0.7))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.white, lineWidth: 2)
                                )
                        }
                        
                        Text(icono)
                            .font(.system(size: 28))
                            .scaleEffect(selection == icono ? 1.2 : 1.0)
                    }
                    .aspectRatio(1, contentMode: .fit)
                    .scaleEffect(selection == icono ? 1.08 : 1.0)
                    .onTapGesture {
                        withAnimation(.spring(response: 0.25, dampingFraction: 0.5)) {
                            selection = icono
                        }
                    }
                }
            }
            .padding(12)
        }
        .background(
            ZStack {
                // Sombra colorida
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.75, green: 0.40, blue: 0.80))
                    .offset(y: 5)
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white.opacity(0.90))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color(red: 0.85, green: 0.55, blue: 0.95), lineWidth: 4)
                    )
            }
        )
    }
}
