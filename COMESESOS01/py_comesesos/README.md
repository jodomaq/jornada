# ComeSesos - Juego de Preguntas y Respuestas

🎓 **Conversión a Python del juego de trivia "ComeSesos" para la Jornada Académica CECyTEM**

## 📋 Descripción

ComeSesos es una aplicación interactiva de preguntas y respuestas diseñada para competencias académicas. Presenta un tablero de 5×4 preguntas organizadas por categorías, con temporizador de cuenta regresiva y efectos de audio.

**Características principales:**
- ✅ Interfaz gráfica con tablero 5×4 (20 preguntas)
- ✅ 5 categorías personalizables (A, C, L, Q, Z)
- ✅ Temporizador con cuenta regresiva (configurable)
- ✅ Efectos de audio para temporizador y respuestas
- ✅ Soporte para múltiples grupos de preguntas
- ✅ Lectura de datos desde Excel o JSON
- ✅ Caché automático para carga rápida

## 🚀 Inicio Rápido (2 minutos)

### Windows - Forma más fácil

1. **Doble clic en `run.bat`** - ¡Eso es todo! El script instalará dependencias y ejecutará la aplicación.

### Forma manual (todos los sistemas)

```bash
# 1. Instalar dependencias
pip install -r requirements.txt

# 2. Ejecutar aplicación
python main.py
```

**¡La aplicación funciona inmediatamente con datos de ejemplo!**

## 📦 Requisitos

- **Python 3.8 o superior**
- Dependencias (instaladas automáticamente):
  - `pygame` - Reproducción de audio
  - `openpyxl` - Lectura de archivos Excel
  - `pandas` - Manipulación de datos
  - `Pillow` - Manejo de imágenes

## 📁 Estructura del Proyecto

```
py_comesesos/
├── main.py                    # ⭐ Punto de entrada principal
├── game_board.py              # Tablero principal 5×4
├── question_dialog.py         # Ventana de preguntas
├── data_loader.py             # Carga Excel/JSON
├── audio_manager.py           # Gestor de audio
├── config.py                  # Configuración
├── utils.py                   # Utilidades
├── requirements.txt           # Dependencias
├── run.bat                    # 🪟 Ejecutar en Windows
├── test_installation.py       # Script de prueba
├── build.py                   # Crear ejecutable
├── ComeSesos.spec             # Config PyInstaller
├── README.md                  # Este archivo
├── USAGE.md                   # Guía detallada
├── QUICKSTART.md              # Inicio rápido
├── PROJECT_SUMMARY.md         # Resumen del proyecto
├── data/
│   └── sample_questions.json  # Datos de ejemplo
├── cache/                     # Caché generado automáticamente
├── audio/                     # Archivos de audio (opcional)
└── images/                    # Imágenes (opcional)
```

## 🎮 Uso de la Aplicación

### Pantalla Principal

1. **Tablero 5×4**: 20 botones con preguntas (A1-Z4)
2. **Selector de Grupo**: Cambia entre Grupo 1, 2, 3 o Final
3. **Botón "Recargar Excel"**: Actualiza datos del archivo Excel
4. **Botón "Reiniciar Botones"**: Habilita todos los botones

### Flujo de Juego

1. Selecciona un grupo (Grupo 1, 2, 3 o Final)
2. Haz clic en un botón de pregunta (ejemplo: A1, C2, L3)
3. Se abre ventana con la pregunta
4. Opciones:
   - **"Corre Tiempo"**: Inicia cuenta regresiva con sonido
   - **"Respuesta"**: Muestra la respuesta con música
   - **"Aceptar"**: Cierra la ventana
5. El botón queda deshabilitado automáticamente

### Menú Contextual (Clic Derecho)

- **Habilitar**: Reactiva un botón
- **Deshabilitar**: Desactiva un botón

## 📊 Configuración de Datos

### Opción 1: Usar archivo Excel (Original)

El programa busca `comesesos01.xls` en:
- Directorio padre (`COMESESOS01/`)
- Carpeta `data/`
- Directorio actual

**Estructura del Excel:**

| Hoja | Contenido |
|------|-----------|
| `GRUPO1$` | Preguntas Grupo 1 |
| `GRUPO2$` | Preguntas Grupo 2 |
| `GRUPO3$` | Preguntas Grupo 3 |
| `Final$` | Preguntas Finales |

**Columnas requeridas:**
- `CLAVE` - Código de pregunta (A1, C1, L1, Q1, Z1, etc.)
- `pregunta` - Texto de la pregunta
- `respuesta` - Texto de la respuesta

### Opción 2: Usar datos de ejemplo (JSON)

Si no hay archivo Excel, se usan datos de ejemplo automáticamente desde `data/sample_questions.json`.

### Opción 3: Crear tu propio JSON

Puedes editar `data/sample_questions.json` con tus preguntas.

## 🔊 Archivos de Audio (Opcionales)

El programa busca estos archivos:
- `tictac.wav` - Sonido del temporizador (loop)
- `Musica-Abrir.wav` - Sonido al mostrar respuesta

**Ubicaciones buscadas:**
- Directorio padre (`COMESESOS01/`)
- Carpeta `audio/`
- Directorio actual

⚠️ **La aplicación funciona sin audio si no encuentra los archivos**

## 🖼️ Imágenes (Opcionales)

- `timeover.gif` - Imagen de "Tiempo Agotado"
- Si no se encuentra, se usa texto alternativo

## 🛠️ Configuración Avanzada

### Cambiar el tiempo del temporizador

Edita `config.py`:
```python
DEFAULT_TIMER_SECONDS = 10  # Cambia a los segundos que desees
```

### Personalizar colores

Edita el diccionario `COLORS` en `config.py`:
```python
COLORS = {
    "button_background": "#00FFFF",  # Amarillo
    "text_background": "#8080FF",    # Rosa
    # ... más colores
}
```

### Modificar categorías

Edita `config.py`:
```python
CATEGORIES = ["A", "C", "L", "Q", "Z"]
CATEGORY_NAMES = {
    "A": "Arte",
    "C": "Ciencias",
    # ...
}
```

## 🏗️ Crear Ejecutable Windows

Para distribuir sin necesidad de Python instalado:

```bash
# Método 1: Usar script de compilación
python build.py

# Método 2: Comando directo
pip install pyinstaller
pyinstaller --clean ComeSesos.spec
```

El ejecutable estará en `dist/ComeSesos.exe`

## 🧪 Verificar Instalación

Ejecuta el script de prueba:

```bash
python test_installation.py
```

Esto verificará:
- ✅ Módulos de Python
- ✅ Archivos del proyecto
- ✅ Configuración
- ✅ Cargador de datos
- ✅ Sistema de audio

## ❓ Solución de Problemas

### Error: "No module named 'pygame'"
```bash
pip install -r requirements.txt
```

### Error al leer Excel (.xls antiguo)
```bash
pip install xlrd
```

### No se encuentra el archivo Excel
- Coloca `comesesos01.xls` en la carpeta padre
- O usa los datos de ejemplo (automático)

### Sin sonido
- Verifica que los archivos WAV estén en la ubicación correcta
- El programa funciona sin audio

### Colores incorrectos
- Los colores están en `config.py`
- Puedes personalizarlos según tus preferencias

## 📚 Documentación Adicional

- **[USAGE.md](USAGE.md)** - Guía de uso completa y detallada
- **[QUICKSTART.md](QUICKSTART.md)** - Inicio rápido (5 minutos)
- **[PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)** - Resumen técnico del proyecto

## 🎯 Diferencias con la versión VB6

| Característica | VB6 | Python |
|----------------|-----|--------|
| Multiplataforma | ❌ Solo Windows | ✅ Windows, Linux, macOS |
| Dependencias | Runtime VB6, DAO, MCI | pip install |
| Licencia | Propietaria | Open Source |
| Carga de datos | Solo Excel (lento) | Excel + JSON caché (rápido) |
| Funcionamiento | Requiere archivos | Datos de ejemplo incluidos |
| Código fuente | Compilado | Editable y modificable |

## 👨‍💻 Créditos

**Versión Original (VB6):**  
L.I. José Donato Maldonado Quiñónez  
ComeSesos Ver 1.1 - CECyTEM Jornada Académica

**Conversión a Python:**  
Noviembre 2025  
Versión 2.0

## 📄 Licencia

Basado en el proyecto original ComeSesos para uso educativo en CECyTEM.

## 🤝 Contribuciones

Si encuentras errores o tienes sugerencias:
1. Revisa el código fuente (está completamente comentado)
2. Modifica según tus necesidades
3. Comparte mejoras con otros usuarios

## 🎓 Para Educadores

Este proyecto es ideal para:
- ✅ Competencias académicas
- ✅ Torneos de conocimiento
- ✅ Jornadas académicas
- ✅ Eventos escolares
- ✅ Aprendizaje interactivo

**¡Personaliza las preguntas y categorías según tu evento!**

---

## 🚀 ¡Empieza Ahora!

```bash
# Forma más rápida (Windows)
run.bat

# O manualmente
pip install -r requirements.txt
python main.py
```

**¡Disfruta del juego!** 🎉
