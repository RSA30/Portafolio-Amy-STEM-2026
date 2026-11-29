import SwiftUI

struct JuegoVista: View {
    @State var juego: Juego
    @State var resultadoActual: ResultadoJuego? = nil
    @State private var faseBatalla: FaseBatalla = .preparacion
    @State var mostrarBotones: Bool = true
    @State var juegoTerminado: Bool = false
    
    @Environment(\.dismiss) private var dismiss
    
    var puntosJugador: Int {
        juego.ganadores.filter { $0.nombre == juego.jugador.nombre }.count
    }
    var puntosOponente: Int {
        juego.ganadores.filter { $0.nombre == juego.oponente.nombre }.count
    }
    
    init(jugador: Jugador) {
        self.juego = Juego(jugador: jugador)
    }
    
    var body: some View {
        ZStack {
            FondoVista()
            
            // Todo el contenido centrado con ancho máximo
            VStack(spacing: 20) {
                
                // Marcador
                if faseBatalla == .preparacion {
                    HStack(spacing: 12) {
                        // Puntos jugador
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(red: 0.05, green: 0.45, blue: 0.20))
                                .offset(y: 4)
                            RoundedRectangle(cornerRadius: 16)
                                .fill(LinearGradient(
                                    colors: [Color(red: 0.65, green: 1.0, blue: 0.70), Color(red: 0.35, green: 0.85, blue: 0.45)],
                                    startPoint: .top, endPoint: .bottom
                                ))
                                .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white, lineWidth: 2))
                            HStack(spacing: 6) {
                                Text(juego.jugador.icono).font(.title2)
                                Text("\(puntosJugador)")
                                    .font(.system(size: 26, weight: .black, design: .rounded))
                                    .foregroundStyle(Color(red: 0.05, green: 0.40, blue: 0.15))
                            }
                            .padding(.horizontal, 16).padding(.vertical, 8)
                        }
                        .frame(maxWidth: .infinity, minHeight: 52)
                        
                        // Ronda
                        VStack(spacing: 1) {
                            Text("RONDA")
                                .font(.system(size: 10, weight: .black, design: .rounded))
                                .foregroundStyle(.white.opacity(0.85))
                            Text("\(juego.rondaActual)/\(juego.rondas)")
                                .font(.system(size: 24, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                        }
                        .padding(.horizontal, 14).padding(.vertical, 8)
                        .background(
                            ZStack {
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color(red: 0.50, green: 0.10, blue: 0.65).opacity(0.5))
                                    .offset(y: 4)
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color(red: 0.65, green: 0.30, blue: 0.85))
                                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.4), lineWidth: 2))
                            }
                        )
                        
                        // Puntos oponente
                        ZStack {
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(red: 0.65, green: 0.10, blue: 0.18))
                                .offset(y: 4)
                            RoundedRectangle(cornerRadius: 16)
                                .fill(LinearGradient(
                                    colors: [Color(red: 1.0, green: 0.70, blue: 0.72), Color(red: 1.0, green: 0.45, blue: 0.50)],
                                    startPoint: .top, endPoint: .bottom
                                ))
                                .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white, lineWidth: 2))
                            HStack(spacing: 6) {
                                Text("\(puntosOponente)")
                                    .font(.system(size: 26, weight: .black, design: .rounded))
                                    .foregroundStyle(Color(red: 0.65, green: 0.05, blue: 0.15))
                                Text(juego.oponente.icono).font(.title2)
                            }
                            .padding(.horizontal, 16).padding(.vertical, 8)
                        }
                        .frame(maxWidth: .infinity, minHeight: 52)
                    }
                    .transition(.opacity.combined(with: .scale))
                }
                
                // Tarjeta oponente
                TarjetaOponente(juego: juego)
                    .offset(y: faseBatalla == .choque || faseBatalla == .resolucion || esGanador(juego.oponente) ? 150 : 0)
                    .scaleEffect(esGanador(juego.oponente) ? 1.4 : (faseBatalla == .resolucion ? 0.0 : 1.0))
                    .opacity(faseBatalla == .resolucion && !esGanador(juego.oponente) ? 0 : 1)
                    .zIndex(esGanador(juego.oponente) ? 2 : 1)
                
                // VS badge
                if faseBatalla == .preparacion {
                    ZStack {
                        Circle().fill(Color(red: 0.90, green: 0.30, blue: 0.10)).frame(width: 48, height: 48).offset(y: 4)
                        Circle()
                            .fill(LinearGradient(colors: [Color(red: 1.0, green: 0.55, blue: 0.10), Color(red: 0.95, green: 0.35, blue: 0.05)], startPoint: .top, endPoint: .bottom))
                            .frame(width: 48, height: 48)
                            .overlay(Circle().stroke(.white, lineWidth: 2))
                        Text("VS").font(.system(size: 17, weight: .black, design: .rounded)).foregroundStyle(.white)
                    }
                    .transition(.opacity)
                }
                
                // Tarjeta jugador
                TarjetaJugador(juego: juego, mostrarBotones: $mostrarBotones)
                    .offset(y: faseBatalla == .choque || faseBatalla == .resolucion || esGanador(juego.jugador) ? -150 : 0)
                    .scaleEffect(esGanador(juego.jugador) ? 1.4 : (faseBatalla == .resolucion ? 0.0 : 1.0))
                    .opacity(faseBatalla == .resolucion && !esGanador(juego.jugador) ? 0 : 1)
                    .zIndex(esGanador(juego.jugador) ? 2 : 1)
                
                // Botón duelo
                if faseBatalla == .preparacion {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color(red: 0.65, green: 0.20, blue: 0.00))
                            .offset(y: 6)
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient(
                                colors: [Color(red: 0.98, green: 0.55, blue: 0.10), Color(red: 0.90, green: 0.35, blue: 0.05)],
                                startPoint: .top, endPoint: .bottom
                            ))
                            .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.5), lineWidth: 2))
                        Button(action: iniciarDuelo) {
                            Text("⚡️ ¡Comienza el Duelo!")
                                .font(.system(size: 20, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                        }
                    }
                    .frame(height: 60)
                    .transition(.opacity.combined(with: .scale))
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            // Ancho máximo centrado — clave para Mac/iPad
            .frame(maxWidth: 680)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .blur(radius: faseBatalla == .fin ? 6 : 0)
            .animation(.easeInOut(duration: 0.3), value: faseBatalla)
            
            // Resultado de ronda — centrado sobre el contenido
            if faseBatalla == .fin, let res = resultadoActual {
                Color.black.opacity(0.35).ignoresSafeArea()
                VistaResultado(juego: juego, resultado: res, alReiniciar: reiniciarRonda)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
            
            // Fin del juego completo
            if juegoTerminado {
                Color.black.opacity(0.65).ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Text("🏁 ¡FIN DEL JUEGO!")
                        .font(.system(size: 34, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                    
                    let gana = puntosJugador > puntosOponente
                    let empata = puntosJugador == puntosOponente
                    
                    VStack(spacing: 10) {
                        Text(gana ? "🏆" : (empata ? "🤝" : "😅")).font(.system(size: 60))
                        Text(gana ? juego.victoriaFrase : (empata ? juego.empateFrase : juego.derrotaFrase))
                            .font(.system(.title2, design: .rounded)).fontWeight(.black)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(gana ? Color(red: 0.10, green: 0.55, blue: 0.25) : (empata ? Color(red: 0.80, green: 0.45, blue: 0.00) : Color(red: 0.80, green: 0.10, blue: 0.20)))
                        Text("\(puntosJugador) — \(puntosOponente)")
                            .font(.system(size: 48, weight: .heavy, design: .rounded))
                    }
                    .padding(28)
                    .background(ZStack {
                        RoundedRectangle(cornerRadius: 28).fill(Color.white.opacity(0.15)).offset(y: 5)
                        RoundedRectangle(cornerRadius: 28).fill(Color.white)
                    })
                    .frame(maxWidth: 420)
                    
                    // Botón jugar de nuevo
                    ZStack {
                        RoundedRectangle(cornerRadius: 20).fill(Color(red: 0.65, green: 0.20, blue: 0.00)).offset(y: 6)
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient(colors: [Color(red: 0.98, green: 0.55, blue: 0.10), Color(red: 0.90, green: 0.35, blue: 0.05)], startPoint: .top, endPoint: .bottom))
                            .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.5), lineWidth: 2))
                        Button { reiniciarJuegoCompleto() } label: {
                            Text("🔄 Jugar de Nuevo")
                                .font(.system(size: 20, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.vertical, 14)
                                .padding(.horizontal, 40)
                        }
                    }
                    .fixedSize()
                }
                .transition(.scale.combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: faseBatalla)
        .animation(.spring(response: 0.5, dampingFraction: 0.7), value: juegoTerminado)
    }
    
    // MARK: - Lógica
    
    func iniciarDuelo() {
        Task {
            mostrarBotones = false
            let resultado = await juego.jugarRonda()
            self.resultadoActual = resultado
            withAnimation(.bouncy(duration: 0.5, extraBounce: 0.2)) { faseBatalla = .choque }
            try? await Task.sleep(for: .seconds(0.6))
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) { faseBatalla = .resolucion }
            try? await Task.sleep(for: .seconds(1.5))
            withAnimation(.easeInOut) {
                faseBatalla = .fin
                mostrarBotones = true
                if juego.rondaActual >= juego.rondas { juegoTerminado = true }
            }
        }
    }
    
    func reiniciarRonda() {
        if !juegoTerminado {
            withAnimation {
                resultadoActual = nil
                faseBatalla = .preparacion
                juego.siguienteRonda()
                juego.mostrandoOponente = false
            }
        }
    }
    
    func reiniciarJuegoCompleto() {
        withAnimation {
            let jugadorActual = juego.jugador
            self.juego = Juego(jugador: jugadorActual)
            resultadoActual = nil
            faseBatalla = .preparacion
            juegoTerminado = false
            mostrarBotones = true
        }
    }
    
    enum FaseBatalla { case preparacion, choque, resolucion, fin }
    
    func esGanador(_ participante: Jugador) -> Bool {
        guard faseBatalla == .resolucion || faseBatalla == .fin else { return false }
        if resultadoActual == .empate { return true }
        if resultadoActual == .gana && participante.nombre == juego.jugador.nombre { return true }
        if resultadoActual == .pierde && participante.nombre == juego.oponente.nombre { return true }
        return false
    }
}

#Preview {
    JuegoVista(jugador: Jugador(nombre: "Yo", icono: "💻"))
}
