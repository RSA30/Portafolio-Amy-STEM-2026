import SwiftUI

struct EquipoVista: View {
    
    @State var nombre: String = ""
    @State var icono: String = "🎮"
    
    var body: some View {
        NavigationStack {
            ZStack {
                FondoVista()
                
                VStack(alignment: .center, spacing: 28) {
                    
                    // Título
                    VStack(spacing: 2) {
                        Text("🎪 Crea tu Equipo")
                            .font(.system(size: 30, weight: .black, design: .rounded))
                            .foregroundStyle(Color(red: 0.55, green: 0.15, blue: 0.70))
                    }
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
                                        .stroke(Color(red: 0.85, green: 0.55, blue: 0.95), lineWidth: 4)
                                )
                        }
                    )
                    
                    // Campo nombre
                    VStack(alignment: .leading, spacing: 10) {
                        Label("¿Cómo se llama tu equipo?", systemImage: "pencil.circle.fill")
                            .font(.system(.title3, design: .rounded))
                            .fontWeight(.bold)
                            .foregroundStyle(Color(red: 0.50, green: 0.10, blue: 0.65))
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(red: 0.50, green: 0.10, blue: 0.65).opacity(0.3))
                                .offset(y: 4)
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.white.opacity(0.95))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color(red: 0.85, green: 0.55, blue: 0.95), lineWidth: 3)
                                )
                            TextField("Nombre del equipo", text: $nombre)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .font(.system(.body, design: .rounded))
                                .fontWeight(.semibold)
                        }
                        .frame(height: 50)
                        .onChange(of: nombre) { _, nuevo in
                            if nuevo.count > 15 { nombre = String(nuevo.prefix(15)) }
                        }
                    }
                    .frame(maxWidth: 400)
                    
                    // Selector de icono
                    VStack(alignment: .leading, spacing: 10) {
                        Label("¿Cuál es tu icono?  →  \(icono)", systemImage: "face.smiling.fill")
                            .font(.system(.title3, design: .rounded))
                            .fontWeight(.bold)
                            .foregroundStyle(Color(red: 0.50, green: 0.10, blue: 0.65))
                        
                        IconGridPicker(selection: $icono)
                            .frame(height: 250)
                    }
                    .frame(maxWidth: 400)
                    
                    // Botón iniciar
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(nombre.isEmpty
                                  ? Color.gray.opacity(0.4)
                                  : Color(red: 0.65, green: 0.20, blue: 0.00))
                            .offset(y: 5)
                        RoundedRectangle(cornerRadius: 20)
                            .fill(nombre.isEmpty
                                  ? LinearGradient(colors: [.gray.opacity(0.5), .gray.opacity(0.4)], startPoint: .top, endPoint: .bottom)
                                  : LinearGradient(colors: [Color(red: 0.98, green: 0.55, blue: 0.10), Color(red: 0.90, green: 0.35, blue: 0.05)], startPoint: .top, endPoint: .bottom))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.white.opacity(0.5), lineWidth: 2)
                            )
                        NavigationLink {
                            JuegoVista(jugador: Jugador(nombre: nombre, icono: icono))
                        } label: {
                            Text("¡Iniciar Duelo! ⚔️")
                                .font(.system(size: 20, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                        }
                        .disabled(nombre.isEmpty)
                    }
                    .frame(maxWidth: 400)
                    .frame(height: 62)
                    .opacity(nombre.isEmpty ? 0.5 : 1.0)
                    .animation(.easeInOut(duration: 0.2), value: nombre.isEmpty)
                }
                .padding(.horizontal, 24)
            }
        }
    }
}

#Preview {
    EquipoVista()
}

