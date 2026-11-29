# Academia de Desarrolladores Jr: programación en Swift para niños de primaria

> Los datos marcados como **[PENDIENTE: …]** faltan por confirmar.

## De qué trata
Clases semanales para que niños de 4.º, 5.º y 6.º de primaria aprendan a programar en Swift, el lenguaje de Apple. Se trabajó con iPads, Apple Pencil, Macs y Swift Playgrounds.

El objetivo fue desarrollar el pensamiento computacional (lógica, resolución de problemas, creatividad y trabajo en equipo) y que los niños se vieran como creadores de tecnología, no solo como usuarios. También se trabajó vocabulario técnico en inglés.

Del programa salieron tres productos:
1. La app "Piedra, Papel... ¡Héroes!": un juego en SwiftUI que los niños personalizan con sus propios personajes.
2. El kit didáctico "Junior Developers": un plan de tres años con presentaciones y planes de sesión en español y en inglés.
3. Las clases, que se dieron en la escuela.

- Organizó: iOS Development Lab de la UDLAP.
- Lugar: Escuela Primaria Benito Juárez, Puebla.
- Periodo: primavera 2026, todos los viernes de 8:00 a 11:30. El plan de trabajo va del 16 de enero al 24 de abril de 2026.
- Alumnos: niños de 4.º, 5.º y 6.º de primaria.
- Difusión: la experiencia se publicó en [Changemakers Community](https://cmlab.org/ic/aprender-a-programar-desde-pequenos-experiencia-tecnologica-en-escuela-primaria-benito-juarez/).

## La app: "Piedra, Papel... ¡Héroes!"
Es una versión de piedra, papel o tijera con héroes. El jugador:
1. crea su equipo: escribe un nombre de hasta 15 letras y elige un ícono;
2. elige un personaje con flechas;
3. se enfrenta a un bot que escoge un personaje al azar, con una animación de ruleta.

Se juegan 3 rondas con marcador, y la app muestra el resultado de cada ronda y el ganador final. También tiene una galería de personajes: cada uno trae su historia y muestra a quién vence.

Cómo está hecha:
- SwiftUI, en un proyecto de Swift Playgrounds (`.swiftpm`) para iOS 18.1 o posterior, en iPad e iPhone.
- 19 archivos Swift, unas 1,600 líneas.
- Lo que los niños modifican: `MisPersonajes.swift` (la lista de personajes, sus historias y a quién vence cada uno) y las imágenes del catálogo `Assets.xcassets`.
- La lógica del juego está en `Ayudas/`:
  - `Juego.swift`: rondas, oponente y ganadores;
  - `Personaje.swift`: la regla de quién vence a quién.
- Las piezas visuales están en `Ayudas/Diseño/`.

### Cómo abrirla
1. En iPad: abrir `codigo_fuente/DueloDeHabilidades.swiftpm` con Swift Playgrounds. En Mac: abrirlo con Swift Playgrounds o con Xcode.
2. Presionar Ejecutar (▶︎).
3. Para agregar un personaje:
   - arrastrar su imagen a `Assets.xcassets`;
   - agregar un `Personaje(...)` en `MisPersonajes.swift`, con su nombre, su imagen, su historia y a quién vence (`venceA`).

Dependencias: ninguna externa. Solo SwiftUI y Swift Playgrounds 4.5 o posterior, o Xcode 16 o posterior (por iOS 18.1).


## El kit didáctico "Junior Developers"
Es un kit para que maestros de primaria enseñen programación a alumnos de 4.º, 5.º y 6.º, con sesiones de 50 a 60 minutos. Hay versiones en español y en inglés.

| Año | Temas | Proyectos de Swift Playgrounds |
|---|---|---|
| Junior Developers 1 | Mecanografía, comandos, bucles, condicionales, operadores lógicos y variables | Get Started with Code, About Me, App Personajes |
| Junior Developers 2 | Bucles while y for, funciones, algoritmos, tipos y parámetros | Learn to Code 1 y 2, Meme Creator |
| Junior Developers 3 | World Building y arrays | Learn to Code 2, Image Gallery, Sound Pad, Recognizing Gestures |

## Plan de trabajo de primavera 2026
Objetivos:
1. Terminar el curso de Swift.
2. Dividir los salones en dos grupos: Equipo Azul (avanzados) y Equipo Rojo (principiantes).
3. Que los grupos avanzados desarrollaran apps.

Apps por grado:
- 4.º: app de matemáticas con fracciones y figuras geométricas.
- 5.º: app de matemáticas con medidas, volúmenes y ecuaciones.
- 6.º: "Mi héroe mi app", en SwiftUI con Swift Charts y Apple Pencil.

| Fecha (2026) | Actividad |
|---|---|
| 16 de enero | Repaso, Reto Express para dividir los grupos y operadores lógicos |
| 6 de febrero | Equipo Rojo: variables, tipos e inicialización. Equipo Azul: introducción a Swift Playgrounds |
| 20 de febrero y 6 de marzo | Dibujo de los personajes del juego con Apple Pencil |
| 13 de marzo | Explicación del juego y de su código |
| 17 de abril | Presentación de apps y entrevistas |
| 30 de enero, 27 de febrero y fin de marzo | Consejo técnico para revisar avances y ajustar el plan |

## Estructura de la carpeta
```
05_Clases_Swift_ninos/
├── README.md
├── presentacion
├── codigo_fuente/
│   └── DueloDeHabilidades.swiftpm/              App "Piedra, Papel... ¡Héroes!" (versión de mayo de 2026)
└── material/
    ├── Plan_y_kit/
    │   ├── Plan_Junior_Developers_3_anios.pdf   Plan de los tres años
    │   ├── Teaching_Kit_Review_es.pages / _en   Descripción del kit
    │   └── S1 y S2 (PDF)                        Planes de las sesiones 1 y 2
    ├── Junior_Developers_1/
    │   ├── Keynotes/                            Presentaciones de las sesiones 1 a 10 (Keynote)
    │   └── Planes_de_sesion/                    Planes de las sesiones 1 a 10 (Pages)
    └── Junior_Developers_2/
        ├── Keynotes/                            Sesiones 3, 4, 5, 6, 9 y 10
        └── Planes_de_sesion/                    Sesiones 3, 4, 5, 6, 9 y 10
```

- Versiones en inglés: están en la [carpeta de Drive](https://drive.google.com/drive/folders/109Jm0mZLDKvoRWAGherHp6T0kwyoZyp2).
- Plan de trabajo: está en el [Google Doc](https://docs.google.com/document/d/1UL8aS1TgIMOtR0EUX2zwoIPZNfVuSTfnLudXuVXFCbg/edit?tab=t.0).
- Formatos: los archivos `.key` y `.pages` se abren con Keynote y Pages, en Mac o iPad.

## Reconocimiento
- Experiencia publicada en Changemakers Community.
