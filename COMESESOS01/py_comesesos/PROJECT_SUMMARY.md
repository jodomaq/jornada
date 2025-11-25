# ComeSesos - Conversión VB6 a Python
# Proyecto completado - Resumen de implementación

## ✅ Archivos Creados

### Código Principal
- ✅ main.py - Punto de entrada de la aplicación
- ✅ game_board.py - Interfaz principal con tablero 5x4
- ✅ question_dialog.py - Ventana modal de preguntas/respuestas
- ✅ data_loader.py - Cargador de datos Excel/JSON
- ✅ audio_manager.py - Gestor de audio con pygame
- ✅ config.py - Configuración y constantes
- ✅ utils.py - Utilidades generales

### Configuración y Build
- ✅ requirements.txt - Dependencias de Python
- ✅ ComeSesos.spec - Configuración de PyInstaller
- ✅ build.py - Script de compilación

### Documentación
- ✅ README.md - Documentación principal
- ✅ USAGE.md - Guía de uso detallada
- ✅ QUICKSTART.md - Guía rápida de inicio

### Datos
- ✅ data/sample_questions.json - Datos de ejemplo

### Directorios creados
- ✅ cache/ - Para caché de datos
- ✅ audio/ - Para archivos de audio
- ✅ images/ - Para imágenes

## 🎯 Características Implementadas

### Interfaz Gráfica (Tkinter)
- ✅ Ventana principal maximizada
- ✅ Tablero 5x4 con 20 botones de preguntas
- ✅ 5 categorías (A, C, L, Q, Z) con encabezados
- ✅ Selector desplegable de grupos (Grupo 1/2/3/Final)
- ✅ Menú contextual (clic derecho) para habilitar/deshabilitar botones
- ✅ Colores y fuentes fieles al diseño VB6

### Ventana de Preguntas
- ✅ Diálogo modal
- ✅ Área de texto grande para pregunta/respuesta
- ✅ Temporizador con cuenta regresiva (10 segundos por defecto)
- ✅ Tres botones: Respuesta, Aceptar, Corre Tiempo
- ✅ Imagen/mensaje "TIEMPO AGOTADO"
- ✅ Cambio automático de pregunta a respuesta

### Manejo de Datos
- ✅ Lectura de archivos Excel (.xls) con openpyxl/pandas
- ✅ Soporte para hojas GRUPO1$, GRUPO2$, GRUPO3$, Final$
- ✅ Caché JSON para carga rápida
- ✅ Búsqueda de preguntas por clave (A1-Z4)
- ✅ Datos de ejemplo si no hay Excel
- ✅ Función de recarga manual

### Audio (pygame.mixer)
- ✅ Reproducción de tictac.wav (temporizador en loop)
- ✅ Reproducción de Musica-Abrir.wav (respuesta)
- ✅ Inicio/parada de sonidos
- ✅ Limpieza adecuada de recursos
- ✅ Funcionamiento sin audio si faltan archivos

### Estado del Juego
- ✅ Mapeo de botones 1-20 a claves A1-Z4
- ✅ Deshabilitación automática de botones al hacer clic
- ✅ Habilitación/deshabilitación manual vía menú
- ✅ Reinicio de todos los botones al cambiar grupo
- ✅ Persistencia de estado durante la sesión

## 📦 Dependencias

```
pygame>=2.5.0      # Audio playback
openpyxl>=3.1.0    # Excel reading
pandas>=2.0.0      # Data manipulation
Pillow>=10.0.0     # Image handling
```

## 🚀 Mejoras sobre VB6

1. **Multiplataforma**: Funciona en Windows, Linux, macOS
2. **Caché JSON**: Carga más rápida que DAO/Excel
3. **Datos de ejemplo**: Funciona sin archivos externos
4. **Código modular**: Separación clara de responsabilidades
5. **Manejo de errores**: Degradación elegante si faltan recursos
6. **Sin instalación de runtime**: Solo Python y pip
7. **Open source**: Todas las librerías son gratuitas

## 🔧 Uso Básico

### Instalación
```bash
cd py_comesesos
pip install -r requirements.txt
```

### Ejecución
```bash
python main.py
```

### Crear ejecutable
```bash
python build.py
# o
pyinstaller ComeSesos.spec
```

## 📁 Estructura de Archivos Excel

El archivo `comesesos01.xls` debe tener:

**Hojas**: GRUPO1$, GRUPO2$, GRUPO3$, Final$

**Columnas**:
- CLAVE: A1, C1, L1, Q1, Z1, A2, C2, ... Z4
- pregunta: Texto de la pregunta
- respuesta: Texto de la respuesta

## 🎮 Flujo de Uso

1. Usuario selecciona grupo (dropdown)
2. Usuario hace clic en botón (A1-Z4)
3. Se abre ventana modal con pregunta
4. Usuario inicia temporizador (opcional)
5. Usuario revela respuesta o espera timeout
6. Usuario cierra ventana
7. Botón queda deshabilitado
8. Repetir o cambiar grupo

## 🐛 Notas de Compatibilidad

### Archivos Excel antiguos (.xls)
Si usa Excel 97-2003 (.xls), puede necesitar:
```bash
pip install xlrd
```

### Audio
Los archivos WAV deben estar en:
- Directorio padre (COMESESOS01/)
- Subcarpeta audio/
- Directorio actual

### Imágenes
Para imagen de "Time Over", colocar `timeover.gif` en:
- Subcarpeta images/
- Directorio padre
- Se usa texto como fallback

## 📝 Archivos Opcionales

Los siguientes archivos son opcionales:
- ❓ comesesos01.xls (usa datos de ejemplo si falta)
- ❓ tictac.wav (funciona sin sonido)
- ❓ Musica-Abrir.wav (funciona sin sonido)
- ❓ timeover.gif (usa texto alternativo)

## 🎨 Personalización

### Cambiar colores
Editar `COLORS` en `config.py`

### Cambiar tiempo
Editar `DEFAULT_TIMER_SECONDS` en `config.py`

### Cambiar fuentes
Editar `FONTS` en `config.py`

### Modificar categorías
Editar `CATEGORIES` y `CATEGORY_NAMES` en `config.py`

## ✨ Características Adicionales

### Menú contextual
- Clic derecho en cualquier botón
- Habilitar/Deshabilitar manualmente

### Recarga de Excel
- Botón "Recargar Excel" en la interfaz
- Actualiza datos sin reiniciar

### Reinicio de botones
- Botón "Reiniciar Botones"
- Habilita todos los botones de golpe

## 🔍 Testing

Cada módulo tiene código de prueba:
```bash
python data_loader.py      # Prueba carga de datos
python audio_manager.py    # Prueba audio
python game_board.py       # Prueba interfaz
python question_dialog.py  # Prueba diálogo
```

## 📚 Documentación

- README.md - Información general
- USAGE.md - Guía completa de uso
- QUICKSTART.md - Inicio rápido
- Comentarios en código fuente

## 🎓 Créditos

**Original VB6**: L.I. José Donato Maldonado Quiñónez
**Conversión Python**: 2025
**Versión**: 2.0

## 📄 Licencia

Basado en el proyecto original ComeSesos para CECyTEM
Código Python generado para uso educativo

---

## ¿Próximos Pasos?

1. ✅ Instalar dependencias: `pip install -r requirements.txt`
2. ✅ Probar aplicación: `python main.py`
3. ⏭️ Copiar archivos de audio (opcional)
4. ⏭️ Preparar archivo Excel con preguntas reales
5. ⏭️ Crear ejecutable: `python build.py`
6. ⏭️ Distribuir aplicación

¡El proyecto está completo y listo para usar! 🎉
