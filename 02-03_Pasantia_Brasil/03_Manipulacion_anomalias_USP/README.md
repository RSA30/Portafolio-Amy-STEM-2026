# Manipulación con detección de anomalías: Spot y Franka (CRob-USP)
 
> **Confidencialidad:** por los protocolos de confidencialidad y propiedad intelectual del Grupo de Robótica Móvil de la USP, los resultados no se pueden presentar completos. Esta carpeta solo incluye la parte que la participante puede mostrar.
> 
> **Trabajo en proceso:** el código incluido es la etapa inicial (*legacy*) del pipeline. El entrenamiento en Isaac Lab y la detección de anomalías siguen en desarrollo.

## De qué trata
Es parte del proyecto *Mobile Robots Applied to the Inspection of the Oil & Gas Industry*. El trabajo empezó con navegación e inspección con el robot cuadrúpedo Boston Dynamics Spot y pasó a la **manipulación robótica** con dos plataformas: el Spot y el brazo **Franka Research 3**.

En la industria del petróleo y el gas, la inspección y el mantenimiento obligan a manipular válvulas, interruptores y seguros en zonas peligrosas. Si un robot hace esas tareas, las personas ya no tienen que entrar a esas zonas. Pero la manipulación real falla: una válvula se atora o una herramienta se resbala. Por eso el robot debe aprender buenas estrategias y darse cuenta cuando algo sale mal.

**Idea central para detectar anomalías:** el robot ejecuta trayectorias conocidas y repetibles. Como se sabe exactamente qué movimiento se *ordenó* (`/joint_command`), se puede comparar con el que el robot *logró* (`/joint_states`). Una interacción física inesperada produce una diferencia medible entre los dos.

## Objetivos y avance
| Objetivo | Estado |
|---|---|
| 1. Recolectar datos de manipulación con el Franka Research 3 en las tareas de HiveBoard, registrados y validados con DataHive | Terminado |
| 2. Entrenar políticas de manipulación por aprendizaje por refuerzo en Isaac Lab, a partir de esos datos | En curso (foco actual) |
| 3. Detectar y clasificar anomalías comparando el movimiento ordenado con el logrado (marco Spot-Anomaly) | Línea continua a mediano plazo |

## Código incluido (`codigo_fuente/spot-anomaly/`)
Es un pipeline para la tarea de girar una válvula con el Franka simulado en Isaac Sim, conectado por ROS 2. Sirve para grabar poses, reproducir una secuencia y guardar los datos que después se usan para comparar el movimiento ordenado con el logrado.


```
03_Manipulacion_anomalias_USP/
├── README.md
└──codigo_fuente/
    ├── requirements.txt
    └── spot-anomaly/
        ├── env/VERSIONS.md                     Entorno congelado: versiones de software y hardware
        ├── legacy/
        │   ├── capture_waypoint.py             Graba la pose actual del Franka (posición, velocidad y esfuerzo por articulación) desde /joint_states
        │   ├── play_waypoints.py               Ejecuta la secuencia de trajectory.yaml publicando en /joint_command
        │   ├── trajectory.yaml                 Secuencia de la tarea: aproximación → contacto → cerrar pinza → giro → abrir pinza → retirada
        │   └── waypoints/                      Poses grabadas: approach.json y contact.json
        └── data/legacy/                        Grabaciones de prueba (rosbag2, SQLite) con /joint_command y /joint_states
            ├── mi_primer_dataset/              20 de agosto de 2026, 131 s, 2,440 mensajes
            └── valve_dataset_1/                21 de agosto de 2026, 32 s, 826 mensajes (300 comandos y 526 estados)

```

## Entorno (según `env/VERSIONS.md`)
| Componente | Versión |
|---|---|
| Sistema operativo | Ubuntu 22.04.5 LTS |
| Isaac Sim | 6.0.1-rc.7, con IsaacSim-ros_workspaces (tag IsaacSim-6.0.1) |
| ROS 2 | Humble (Python 3.10) |
| GPU | NVIDIA RTX A2000 12 GB (máquina virtual compartida) |
| Simulación medida | `/clock` a ~55 Hz con interfaz gráfica (paso de física 1/60 s) |

**Dependencias:** ROS 2 Humble (`rclpy`, `sensor_msgs`), Isaac Sim con el puente de ROS 2, y `PyYAML` (en `requirements.txt`).

## Cómo usarlo
Primero abre la escena del Franka en Isaac Sim y dale **Play**. Después:

```bash
# 1. Grabar una pose (una por cada paso de la secuencia: A, B, C...)
python3 capture_waypoint.py --valve valve_a --pose A --notes "aproximación"

# 2. En otra terminal, grabar los datos
ros2 bag record -o valve_dataset_1 /joint_command /joint_states

# 3. Reproducir la secuencia
python3 play_waypoints.py --valve valve_a --config trajectory.yaml
```

Las poses se guardan en `data/waypoints/<válvula>/<pose>.json`.

## Detalles por resolver (el código está en proceso)
- **Formato de las poses:** `approach.json` y `contact.json` usan el formato anterior (`joint_names` + `positions`). `play_waypoints.py` espera el formato nuevo (`arm_joints`) en `data/waypoints/<válvula>/A.json`, `B.json`, `C.json`. Para reproducirlas hay que volver a grabarlas con `capture_waypoint.py` o convertirlas.
- **Pose C:** `trajectory.yaml` usa la pose C (giro), pero todavía no está grabada.
- **Créditos:** los scripts siguen el formato de poses y trayectorias de Ana Luiza Varela.
  
## Origen y participantes
- **Pasantía:** Prácticas Profesionales II de la UDLAP, en el Grupo de Robótica Móvil de la Escola de Engenharia de São Carlos (USP, Brasil), de junio a diciembre de 2026.
- **Sin competencia asociada.**

| Integrante | Rol |
|---|---|
| Amy Marianee Ramírez Sánchez | Pasante de investigación |
| Ricardo Viela de Godoy | Tutor en la USP |
| Ana Luiza Varela | Autora del formato de poses y trayectorias en el que se basan los scripts |

## Licencia y créditos
Este trabajo se realizó durante mi pasantía en el **Grupo de Robótica Móvil (LabRoM)** de la **Escola de Engenharia de São Carlos, Universidade de São Paulo (EESC-USP)**, Brasil.

- **Tutor en la USP:** Ricardo V. de Godoy
- **Formato de poses y trayectorias:** Ana Luiza Varela
- **Robots y equipo del laboratorio:** Boston Dynamics Spot, ANYmal, Franka Research 3 y LeRobot SO-101
- **Mentoras en la UDLAP:** Dra. Zobeida Guzmán 

El código, los datos y las imágenes de esta carpeta pertenecen al Grupo de Robótica Móvil de la EESC-USP y se comparten solo con fines académicos y de evaluación. 
