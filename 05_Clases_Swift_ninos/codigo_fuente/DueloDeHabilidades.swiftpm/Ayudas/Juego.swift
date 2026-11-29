import SwiftUI


@Observable
class Juego {
    // Número de rondas del juego
    let rondas: Int = 3
    // Ronda actual del juego
    var rondaActual: Int = 1
    
    // Lista de todos los personajes disponibles
    var personajes: [Personaje] = Personaje.todos
    
    // Nuestro oponente
    let oponente = Jugador()
    
    // Nosotros
    var jugador: Jugador
    
    // Registro de rondas ganadas
    var ganadores: [Jugador] = []
    
    // Para animación de selección de oponente
    var mostrandoOponente: Bool = false

    
    // Frases del juego
    var rondaGanadaFrase: String = "¡Bien! Ganaste la ronda"
    var rondaPerdidaFrase: String = "¡Uy! Perdiste la ronda"
    var rondaEmpateFrase: String = "¡Nada! Fue un empate"
    var victoriaFrase: String = "¡Felicidades! GANASTE"
    var derrotaFrase: String = "Perdiste. Inténtalo la próxima vez"
    var empateFrase: String = "Es un empate"
    
    init(jugador: Jugador) {
        self.jugador = jugador
    }
    
    // Calcula resultados del juego
    public func jugarRonda() async -> ResultadoJuego {
        // Seleccionamos un oponente aleatorio
        await self.seleccionarOponente()

        let resultado = jugador.personaje.compara(con: oponente.personaje)
        
        if resultado == .gana {
            ganadores.append(jugador)
        } else if resultado == .pierde {
            ganadores.append(oponente)
        }
        
        return resultado
    }
    
    func seleccionarOponente() async {
        withAnimation(.snappy()) {
            mostrandoOponente = true
        }
        
        for _ in 0..<20 {
            try? await Task.sleep(for: .seconds(0.1))
            oponente.personaje = personajes.randomElement()!
        }
        oponente.personaje = personajes.randomElement()!
        
        try? await Task.sleep(for: .seconds(1)) // 0.5 sec

    }

    
    public func agregarPersonajes(_ personajes: [Personaje]) {
        self.personajes.append(contentsOf: personajes)
    }
    
    public func agregarPersonaje(_ personaje: Personaje) {
        self.personajes.append(personaje)
    }
    
    func siguienteRonda() {
        rondaActual += 1
    }
}
