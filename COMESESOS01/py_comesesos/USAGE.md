# Instrucciones de Uso - ComeSesos

## Primeros Pasos

### 1. Instalación de Dependencias

Abre una terminal (PowerShell o CMD) en la carpeta `py_comesesos` y ejecuta:

```bash
pip install -r requirements.txt
```

### 2. Preparar los Datos

Tienes dos opciones:

#### Opción A: Usar el archivo Excel original

1. El programa buscará automáticamente el archivo `comesesos01.xls` en:
   - El directorio padre (COMESESOS01/)
   - La subcarpeta `data/`
   - El directorio actual

2. El archivo Excel debe tener las siguientes hojas:
   - `GRUPO1$` (o `GRUPO1`)
   - `GRUPO2$` (o `GRUPO2`)
   - `GRUPO3$` (o `GRUPO3`)
   - `Final$` (o `Final`)

3. Cada hoja debe tener estas columnas:
   - `CLAVE` - Código de la pregunta (A1, C1, L1, Q1, Z1, A2, etc.)
   - `pregunta` - Texto de la pregunta
   - `respuesta` - Texto de la respuesta

#### Opción B: Usar datos de ejemplo

Si no tienes el archivo Excel, el programa usará datos de ejemplo automáticamente.

### 3. Preparar Archivos de Audio (Opcional)

El programa buscará estos archivos de audio:
- `tictac.wav` - Sonido del temporizador
- `Musica-Abrir.wav` - Sonido al revelar respuesta

Ubicaciones donde se buscan:
- Directorio padre (COMESESOS01/)
- Subcarpeta `audio/`
- Directorio actual

Si no se encuentran, el programa funcionará sin sonido.

### 4. Ejecutar el Programa

```bash
python main.py
```

## Uso del Programa

### Pantalla Principal

La pantalla principal muestra:
- **Tablero 5x4**: 20 botones organizados en 5 categorías (A, C, L, Q, Z) y 4 niveles
- **Selector de Grupo**: Menú desplegable para cambiar entre Grupo 1, 2, 3 o Final
- **Botón "Recargar Excel"**: Recarga los datos desde el archivo Excel
- **Botón "Reiniciar Botones"**: Habilita todos los botones nuevamente

### Seleccionar una Pregunta

1. Haz clic en cualquier botón del tablero (ejemplo: A1, C2, L3)
2. Se abrirá una ventana modal con la pregunta
3. El botón se deshabilitará automáticamente

### Ventana de Pregunta

La ventana de pregunta tiene:
- **Área de texto grande**: Muestra la pregunta (o respuesta)
- **Temporizador**: Muestra el tiempo restante (10 segundos por defecto)
- **Tres botones**:
  - **Respuesta**: Muestra la respuesta y reproduce sonido
  - **Aceptar**: Cierra la ventana y vuelve al tablero
  - **Corre Tiempo**: Inicia el temporizador con sonido

### Flujo Típico

1. Clic en un botón de pregunta → Se abre la ventana con la pregunta
2. Clic en "Corre Tiempo" → Inicia cuenta regresiva con sonido
3. Opción A: Esperar que termine el tiempo → Muestra "TIEMPO AGOTADO"
4. Opción B: Clic en "Respuesta" → Muestra la respuesta con sonido
5. Clic en "Aceptar" → Vuelve al tablero principal

### Menú Contextual (Clic Derecho)

Haz clic derecho en cualquier botón para:
- **Habilitar**: Reactivar un botón previamente deshabilitado
- **Deshabilitar**: Desactivar un botón manualmente

### Cambiar de Grupo

1. Usa el selector desplegable en la parte inferior
2. Selecciona "Grupo 1", "Grupo 2", "Grupo 3" o "Final"
3. Todos los botones se rehabilitarán automáticamente

## Estructura de Archivos

```
py_comesesos/
├── main.py                 # Punto de entrada
├── game_board.py          # Tablero principal
├── question_dialog.py     # Ventana de preguntas
├── data_loader.py         # Cargador de datos Excel/JSON
├── audio_manager.py       # Gestor de audio
├── config.py              # Configuración
├── utils.py               # Utilidades
├── requirements.txt       # Dependencias
├── README.md              # Este archivo
├── USAGE.md              # Instrucciones detalladas
├── data/
│   └── sample_questions.json  # Datos de ejemplo
├── cache/
│   └── questions_cache.json   # Caché generado automáticamente
├── audio/                 # Archivos de audio (opcional)
└── images/                # Imágenes (opcional)
```

## Solución de Problemas

### Error: "No module named 'pygame'"
```bash
pip install pygame
```

### Error: "Excel file not found"
- Coloca `comesesos01.xls` en el directorio padre o en `data/`
- O usa los datos de ejemplo que se generan automáticamente

### Sin sonido
- Verifica que los archivos WAV estén en la ubicación correcta
- El programa funcionará sin audio si no encuentra los archivos

### Error al leer Excel
- Para archivos .xls antiguos, instala xlrd:
```bash
pip install xlrd
```

### Los colores se ven mal
- Los colores están configurados en `config.py`
- Puedes modificar el diccionario `COLORS` según tus preferencias

## Crear Ejecutable Independiente

Para crear un ejecutable .exe que no requiera Python instalado:

```bash
pip install pyinstaller
pyinstaller --onefile --windowed --name ComeSesos main.py
```

El ejecutable estará en la carpeta `dist/`

## Personalización

### Cambiar el tiempo del temporizador

Edita `config.py` y modifica:
```python
DEFAULT_TIMER_SECONDS = 10  # Cambia a los segundos que desees
```

### Cambiar colores

Edita el diccionario `COLORS` en `config.py`

### Cambiar fuentes

Edita el diccionario `FONTS` en `config.py`

### Modificar categorías

Edita las listas `CATEGORIES` y `CATEGORY_NAMES` en `config.py`

## Contacto y Soporte

Para problemas o sugerencias, consulta el código fuente o la documentación original del proyecto VB6.

**Versión Python:** 2.0  
**Conversión:** 2025  
**Basado en:** ComeSesos VB6 por L.I. José Donato Maldonado Quiñónez
