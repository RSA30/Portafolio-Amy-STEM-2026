import SwiftUI

enum JugadorTipo {
    case bot
    case humano
}

@Observable
class Jugador {
    
    let tipo: JugadorTipo
    let nombre: String
    let icono: String 
    var rondasGanadas = 0
    var personaje: Personaje = .todos[0]
    
    init(nombre: String, icono: String) {
        self.nombre = nombre
        self.icono = icono
        self.tipo = .humano
    }
    
    init(tipo: JugadorTipo = .bot) {
        self.nombre = "Bot"
        self.icono = "🤖"
        self.tipo = tipo
    }
}
