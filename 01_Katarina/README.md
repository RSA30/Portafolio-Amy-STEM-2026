# Katarina: robot limpiador de playa

> Los datos marcados como **[PENDIENTE: …]** faltan por confirmar.

## De qué trata
Katarina es un robot limpiador de playa que recolecta latas. Tiene tres partes:

- Intake: recoge latas negras.
- Indexer: transporta las latas con bandas.
- Almacenamiento: guarda las latas recolectadas.

El chasis es de aluminio y MDF, con tracción trasera de dos motores DC y transmisión por bandas.

El control usa dos nodos. La Raspberry Pi 4 es el maestro y el ESP32 es el esclavo. Para detectar y seguir las latas, el robot usa visión por color: captura la imagen en RGB, la convierte a HSV, le aplica filtros morfológicos y calcula momentos. Se maneja desde una interfaz web por Wi-Fi y tiene modo autónomo.

## Evento y resultado
- Evento: Torneo Mexicano de Robótica 2026, categoría Robots Limpiadores de Playa. Lo organizaron la Federación Mexicana de Robótica, el Gobierno del Estado de Puebla y la UTBIS. Fue del 16 al 18 de abril de 2026 en la UTBIS, San José Chiapa, Puebla.
- Resultado: 5.º lugar de 23.
- Premio: 1.er lugar al mejor cartel.

## Equipo AZSTEM
| Integrante | Rol |
|---|---|
| Amy Marianee Ramírez Sánchez | Electrónica |
| Melanie Sayuri Solis Fuentes | Electrónica |
| Angel Gabriel Mungia Velazquez | Electrónica |
| Elías Uriel Olmos Hernández | Electrónica |
| Francisco Viveros Mendoza | Programación (incluida la interfaz web) |
| Sebastián René García Herrero | Programación (incluida la interfaz web) |
| Alejandra Valentina Cruz Ruiz | Visión |
| Artemio Espino Argüelles | Mecánica |
| Juan Pablo Lopez Moreno | Mecánica |
| José de Jesús Flores Rojas | Mecánica |
| Dra. Alejandra Hernández Sánchez | Mentora |

## Estructura de la carpeta
```
01_Katarina/
├── README.md
├── codigo_fuente/
│   ├── interfaz_web/index.html                           Interfaz de control (Francisco Viveros y Sebastián García)
│   └── hardware/
│       ├── Esquematico_general_Katarina.pdf              Esquemático en EasyEDA (la hoja 2 es la versión sin ultrasónicos)
│       └── Esquematico_tarjeta_distribucion_Amy.pdf      Tarjeta de distribución (Board4)
└── presentacion/
    └── Cartel_Katarina_TMR2026.pdf                       Cartel ganador del 1.er lugar
```

## Electrónica 
- Control: ESP32 y Raspberry Pi 4. La Raspberry se alimenta con dos baterías portátiles USB y tiene conectada una cámara USB para la visión.
- Motores: tres drivers BTS7960, uno para cada motor (izquierdo, derecho y bandas).
- Aislamiento: optoacopladores PC817 entre las señales del ESP32 y los drivers y servos.
- Potencia: alimentación de 12 V regulada a 5 V, con relés de encendido.
- Tarjeta de distribución (Board4): borneras WJ500V-5.08 de 2 pines para 5 V y GND, un capacitor de 100 µF y resistencias. 

## Cómo usar la interfaz web
1. Enciende el robot y conecta la computadora o el celular a la red Wi-Fi del ESP32.
2. Abre `codigo_fuente/interfaz_web/index.html` en el navegador. Se conecta sola por WebSocket a `ws://192.168.4.1:81/`.
3. En la terminal de la página debe aparecer "[OK] Sistema conectado y listo".

Cada botón envía una letra al ESP32:

| Función | Comando |
|---|---|
| Avanzar / retroceder / izquierda / derecha / alto | `F` / `B` / `L` / `R` / `S` |
| Motor izquierdo: velocidad + / − | `P` / `Ñ` |
| Motor derecho: velocidad + / − | `W` / `X` |
| Banda: avanzar / detener | `J` / `M` |
| Banda: velocidad + / − | `Q` / `A` |
| Velocidad base: subir / bajar | `Y` / `T` |
| Accesorios ACC / ACC− / DM / Dm / IM / Im | `K` / `k` / `D` / `E` / `I` / `N` |
| Activar o desactivar el modo autónomo | `Z` |

En modo autónomo, la interfaz bloquea los controles manuales.

## Créditos
Equipo AZSTEM. La autoría de cada parte está en la tabla del equipo.
