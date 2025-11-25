# SUBIBAJA - Conversión de VB6 a Python

## Resumen de Conversión

Este documento describe la conversión exitosa del proyecto SUBIBAJA de Visual Basic 6 a Python usando tkinter.

## Archivos Creados

### Código Principal
- **main.py** - Aplicación principal con interfaz tkinter
  - Ventana fullscreen sin bordes
  - 4 columnas de equipos con indicadores visuales
  - Escala vertical de -100 a +100 puntos
  - Manejo de teclado (flechas, números 1-4, Escape)

- **game_logic.py** - Lógica del juego
  - Gestión de puntajes de equipos
  - Movimientos arriba/abajo
  - Validación de límites (-10 a +10 niveles = -100 a +100 puntos)
  - Registro de estados

- **audio_manager.py** - Gestión de audio
  - Reproducción de archivos WAV usando pygame.mixer
  - Reemplaza MCI32.OCX de VB6
  - Manejo de errores si pygame no está disponible

- **logger.py** - Sistema de registro
  - Reemplaza FileSystemObject de VB6
  - Logs en directorio local (logs/game_log.txt)
  - No requiere rutas hardcodeadas como c:\SUBIBAJA\

### Archivos de Soporte
- **requirements.txt** - Dependencias Python (pygame)
- **README.md** - Documentación completa de uso
- **run.bat** - Script de lanzamiento para Windows
- **test_game.py** - Script de prueba de componentes

### Assets
- **assets/afirmativo.wav** - Sonido para movimientos positivos
- **assets/negativo.wav** - Sonido para movimientos negativos

## Mapeo de Funcionalidad VB6 → Python

| VB6 | Python | Notas |
|-----|--------|-------|
| Form SUBIBAJA | class SubibajaApp | Ventana principal fullscreen |
| Modulo.bas | game_logic.py | Lógica de juego modularizada |
| ModuloInicio.bas | main() en main.py | Punto de entrada |
| MCI32.OCX (MMControl) | pygame.mixer | Reproducción de audio WAV |
| FileSystemObject | logger.py | Logging nativo de Python |
| imgEquipo(0-3) | Canvas ovals | Marcadores de equipos |
| ShapeAZUL/ShapeROJO | Canvas rectangles | Barras de color para puntajes |
| KeyPreview + KeyPress | root.bind('<KeyPress>') | Eventos de teclado |
| mas10, mas9, etc. | get_y_position() | Conversión score→pixel |

## Características Preservadas

✅ Ventana fullscreen sin bordes  
✅ 4 equipos con puntajes independientes  
✅ Escala visual de -100 a +100 puntos  
✅ Barras azules (positivo) y rojas (negativo)  
✅ Sonidos afirmativo/negativo  
✅ Logging de sesiones y movimientos  
✅ Mensajes "You Win" / "You Lose"  
✅ Salida con confirmación (Escape)  

## Mejoras Implementadas

🔹 **Multiplataforma**: Funciona en Windows, Linux, macOS  
🔹 **Rutas configurables**: No usa c:\SUBIBAJA\ hardcodeado  
🔹 **Arquitectura modular**: Separación clara de responsabilidades  
🔹 **Selección rápida**: Teclas 1-4 para cambiar de equipo  
🔹 **Manejo de errores**: Audio se deshabilita gracefully si falta pygame  
🔹 **Código limpio**: Python moderno con docstrings  

## Estructura del Proyecto

```
py_subibaja/
├── main.py              # UI y aplicación principal (tkinter)
├── game_logic.py        # Lógica de equipos y puntajes
├── audio_manager.py     # Reproducción de sonidos (pygame)
├── logger.py            # Sistema de logging
├── requirements.txt     # pygame>=2.0.0
├── README.md            # Documentación de usuario
├── run.bat              # Lanzador Windows
├── test_game.py         # Tests de componentes
├── assets/              # Recursos de audio
│   ├── afirmativo.wav   # Sonido positivo
│   └── negativo.wav     # Sonido negativo
└── logs/                # Directorio de logs (auto-creado)
    └── game_log.txt     # Registro de sesiones
```

## Controles

- **1, 2, 3, 4**: Seleccionar equipo
- **Flecha Arriba**: Subir equipo (+10 puntos)
- **Flecha Abajo**: Bajar equipo (-10 puntos)
- **Escape**: Salir (con confirmación)

## Instalación y Uso

```bash
# Instalar dependencias
pip install -r requirements.txt

# Ejecutar aplicación
python main.py

# O en Windows
run.bat
```

## Compatibilidad

- **Python**: 3.6+
- **SO**: Windows, Linux, macOS
- **Dependencias**: pygame (para audio)

## Notas Técnicas

### Conversión de Puntajes
- VB6 usaba niveles -10 a +10 internamente
- Cada nivel = 10 puntos visuales
- Python mantiene la misma lógica

### Posiciones en Píxeles
Las posiciones Y se preservaron del código VB6:
- mas10 = 340 (nivel +10)
- cero = 5340 (nivel 0)
- menos10 = 9900 (nivel -10)

### Audio
- VB6: MCI32.OCX con rutas absolutas c:\SUBIBAJA\
- Python: pygame.mixer con rutas relativas desde assets/

### Logging
- VB6: FSO con c:\SUBIBAJA\log.txt
- Python: logs/game_log.txt en directorio de aplicación

## Estado de la Conversión

✅ **Completado** - Todas las funcionalidades principales implementadas
✅ **Probado** - Dependencias verificadas
✅ **Documentado** - README y código con docstrings
✅ **Responsive** - UI adaptable a diferentes resoluciones de pantalla
✅ **Build System** - Script de compilación a EXE incluido

## Compilación a Ejecutable

Para crear un archivo `.exe` standalone:

```bash
# Opción 1: Script automático
build.bat

# Opción 2: Manual
python build.py
```

Ver `BUILD_INSTRUCTIONS.md` para detalles completos.

## Cambios Recientes (v1.1)

### Corrección de UI Distorsionada
**Problema**: La interfaz original usaba coordenadas absolutas en píxeles (place()), causando distorsión en diferentes resoluciones de pantalla.

**Solución**: Rediseño completo del layout usando pack() y dimensiones relativas:
- ✅ Escala izquierda con pack(side=LEFT)
- ✅ Columnas de equipos distribuidas equitativamente
- ✅ Canvas con dimensiones relativas al tamaño de pantalla
- ✅ Posiciones Y normalizadas (0.0 a 1.0) en lugar de píxeles fijos
- ✅ Marcadores y barras escalados proporcionalmente

### Sistema de Build
- ✅ `build.py` - Script interactivo de compilación
- ✅ `build.bat` - Launcher rápido para Windows
- ✅ PyInstaller configurado con todas las dependencias
- ✅ Opción de paquete portable con estructura de carpetas

## Próximos Pasos Opcionales

- [ ] Crear ejecutable con PyInstaller
- [ ] Agregar iconos personalizados para equipos
- [ ] Implementar temas de color configurables
- [ ] Agregar pantalla de configuración
- [ ] Soporte para más de 4 equipos

---

**Fecha de Conversión**: 2025-11-25  
**VB6 Original**: SUBIBAJA.vbp  
**Python Port**: py_subibaja/
