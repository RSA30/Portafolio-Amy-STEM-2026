import SwiftUI


class Personaje: Identifiable, Equatable, Hashable {
    let id: UUID = UUID()
    let nombre: String
    let imagen: String
    var color: Color = .indigo
    var venceA: [String]
    var oponentesVencidos = Set<Personaje>()
    var historia: [String]
    
    init(nombre: String, imagen: String, historia: [String] = [], venceA: [String] = [], color: Color = .indigo) {
        self.nombre = nombre
        self.imagen = imagen
        self.historia = historia
        self.venceA = venceA
        self.color = color
    }
    
    public func vence(_ personajes: [Personaje]) {
        self.oponentesVencidos.formUnion(personajes)
    }
    
    public func vence(_ personaje: Personaje) {
        self.vence([personaje])
    }
    
    func esGanador(comparadoCon personaje: Personaje) -> Bool {
        print("\(self.imagen) está comparándose con \(personaje.imagen)")
        return oponentesVencidos.contains(personaje)
    }
    
    func compara(con personaje: Personaje) -> ResultadoJuego {
        if esGanador(comparadoCon: personaje) {
            print("\(self.imagen) venció a \(personaje.imagen)")
            return .gana
        }
        else if personaje.esGanador(comparadoCon: self) {
            print("\(personaje.imagen) venció a \(self.imagen)")
            return .pierde
        }
        
        return .empate
    }
    
    @ViewBuilder
    func vista() -> some View {
        Image(self.imagen)
            .resizable()
            .scaledToFit()
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke(self.color, lineWidth: 6) 
            )
            .frame(width: 200, height: 200)
    }
    
    public static func == (lhs: Personaje, rhs: Personaje) -> Bool {
        return lhs.imagen == rhs.imagen && lhs.nombre == rhs.nombre
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(nombre)
        hasher.combine(imagen)
    }

}
