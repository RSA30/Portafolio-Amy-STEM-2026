# HiveBoard: benchmark abierto de mecanismos industriales para manipulación robótica y protésica

## De qué trata
HiveBoard es un benchmark abierto, modular e imprimible en 3D de mecanismos industriales: válvulas de bola y de compuerta, interruptor, roscas, socket de foco, inserción de clavija, botón, llave y cerradura, cajón y amortiguador.

Los 12 accesorios se montan en una base de panal hexagonal y se agrupan en tres tipos de habilidad: torque, precisión y ensamble compuesto. En total forman 13 condiciones de evaluación.

El paquete incluye:
- archivos para imprimir;
- modelos para simulación (URDF y USD) con entornos de Isaac Lab;
- un protocolo de cinco pruebas por condición;
- un evaluador en el navegador (*Evaluation Runner*).

En el artículo del workshop se probaron 5 plataformas en distintos laboratorios (325 pruebas). Además, 4 sujetos humanos sirvieron como referencia (260 pruebas). Ninguna plataforma completó las 13 condiciones.

Título: *HiveBoard: An Open, Modular, 3D-Printed Benchmark of Industrial Mechanisms for Robotic and Prosthetic Manipulation*.

## Evento y premio
- Evento: IARL 2026, *1st International Workshop on Industrial Applications of Robot Learning*, dentro de IEEE/RSJ IROS 2026. Fue el 27 de septiembre de 2026 en Pittsburgh, PA (EE. UU.).
- Premio: Best Poster Presentation Award, votado por el comité organizador del workshop.
- Certificado: [ver certificado (Drive)](https://drive.google.com/file/d/1zbhCVdVmx7mrFm6tEE5kYQ4g-DKSOfoG/view?usp=drive_link).
- Artículo del workshop: https://aistairc.github.io/IROS2026-workshop/assets/pdf/papers/21.pdf

## Mi participación
Amy M. Ramírez Sánchez participó como coautora, con afiliación a la Dirección de Innovación Tecnológica de la UDLAP. Es la autora 13 de 22.

Recolecté episodios de manipulación con el brazo Franka Research 3 en las tareas de HiveBoard, y los registré y validé con DataHive. Lo hice como parte de mi pasantía en el Grupo de Robótica Móvil de la USP.

## Autores
En el orden del artículo del workshop y del certificado:

Ricardo V. Godoy, Enzo F. de Souza, Matheus P. Angarola, Rudy De-Xin de Lange, Juliano Negri, João Aires Marsicano, João H. Alessio, Victor I. van Halst, Aravind Elanjimattathil Vijayan, Gianluca Capezzuto, Felipe Tommaselli, Giuseppe Milazzo, **Amy M. Ramírez Sánchez**, Francisco Affonso, Rafael R. Baptista, Meiko A. van Berge, Girish Chowdhary, Ranulfo Bezerra, Gustavo J. G. Lahr, Lucas Ferrari Gerez, Antonio Bicchi y Marcelo Becker.

Participaron la USP, la University of Glasgow, ETH Zurich, el Istituto Italiano di Tecnologia, la UDLAP, la University of Illinois Urbana-Champaign, la Tohoku University y el Hospital Israelita Albert Einstein, además de un investigador independiente.

> El sitio web del proyecto muestra una versión extendida, en revisión en una revista, con otra lista de autores y más plataformas. Esta carpeta usa la versión del workshop, que es la que ganó el premio.

## Estructura de la carpeta
```
02_HiveBoard/
├── README.md
└── codigo_fuente/ENLACES.md                El código es público en GitHub


## Código fuente y documentación
| Recurso | Enlace |
|---|---|
| Repositorio principal: STL, CAD, URDF/USD, protocolo y plantillas | https://github.com/hiveboard-bench/HiveBoard |

Los demás repositorios (Isaac Lab, ManiSkill, DataHive y la configuración del Franka) están en `codigo_fuente/ENLACES.md`.

## Cómo usarlo (resumen del README oficial)
1. Imprimir las piezas en PLA siguiendo la guía de impresión. Se necesita un área de impresión de 300 × 300 mm. Antes de imprimir todo, probar el ajuste a presión con una celda y una base de accesorio.
2. Armar el tablero y revisar que cada mecanismo se mueva libremente.
3. Leer el protocolo de evaluación.
4. Registrar 5 pruebas por cada una de las 13 condiciones (65 en total) con el Evaluation Runner o con las plantillas CSV/XLSX.

## Créditos
HiveBoard es un proyecto colaborativo liderado por el Grupo de Robótica Móvil de la EESC-USP, con 8 instituciones de 7 países (ver la lista de autores). Mi participación fue parte de la pasantía en ese grupo, bajo la tutoría de Ricardo V. de Godoy.

## Licencia
GitHub indica licencia MIT, pero el README dice que el proyecto es para investigación, educación y prototipos.

## Para la demo
- Demo en el navegador: lista, no requiere instalar nada (https://hiveboard-bench.github.io/sim/hiveboard-sim.html).
