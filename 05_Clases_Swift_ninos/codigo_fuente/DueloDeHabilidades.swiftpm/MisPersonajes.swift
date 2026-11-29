import SwiftUI

extension Personaje {
    
    static var todos: [Personaje] {
        
        let lista = [
            Personaje(
                nombre: "Geo, el Constructor de los Bosques",
                imagen: "Geo",
                historia: ["Amigable, fuerte y sabio. Protector de la tierra."],
                venceA: ["Luna"],
                color: .green
            ),
            
            Personaje(
                nombre: "Luna, la Guardiana de las Estrellas",
                imagen: "Luna",
                historia: ["Usa el poder de las estrellas para iluminar el camino."],
                venceA: ["Pixel"],
                color: .blue
            ),
            
            Personaje(
                nombre: "Pixel, la Inventora de las Mil Ideas",
                imagen: "Pixel",
                historia: ["Crea máquinas increíbles con solo pensarlo."],
                venceA: ["Geo"],
                color: .orange
            ),
            
            Personaje(
                nombre: "Aura, la Reina del Arcoíris",
                imagen: "Aura",
                historia: ["Domina la luz y el color con poder absoluto."],
                venceA: ["Geo"],
                color: Color(red: 0.75, green: 0.40, blue: 0.95)
            ),
            
            Personaje(
                nombre: "Cora, la Guardiana del Océano",
                imagen: "Cora",
                historia: ["Nada entre corrientes y controla las mareas."],
                venceA: ["Nix"],
                color: Color(red: 0.15, green: 0.75, blue: 0.80)
            ),
            
            Personaje(
                nombre: "Koda, el DJ del Universo",
                imagen: "Koda",
                historia: ["Sus beats hacen vibrar galaxias enteras."],
                venceA: ["Aura"],
                color: Color(red: 0.20, green: 0.90, blue: 0.50)
            ),
            
            Personaje(
                nombre: "Nix, el Brujo del Cosmos",
                imagen: "Nix",
                historia: ["Viaja entre dimensiones con su escoba estelar."],
                venceA: ["Koda"],
                color: Color(red: 0.45, green: 0.20, blue: 0.75)
            ),
        ]
        
        for personaje in lista {
            for oponenteNombre in personaje.venceA {
                if let oponente = lista.first(where: { $0.nombre.contains(oponenteNombre) }) {
                    personaje.vence(oponente)
                }
            }
        }
        
        return lista
    }
}

