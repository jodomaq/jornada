# GUÍA RÁPIDA - Compilación a EXE

## Método 1: Script Automático (Recomendado)

### Windows
Simplemente ejecuta:
```
build.bat
```

El script hará:
1. ✅ Verificar Python
2. ✅ Instalar dependencias (pygame, pyinstaller)
3. ✅ Compilar el proyecto
4. ✅ Crear el ejecutable en `dist/SUBIBAJA.exe`

## Método 2: Manual

### Paso 1: Instalar dependencias
```bash
pip install -r requirements.txt
```

### Paso 2: Ejecutar build.py
```bash
python build.py
```

Sigue las instrucciones interactivas:
- ¿Limpiar builds anteriores? → `y`
- ¿Crear paquete portable? → `y`

## Resultado

Después de compilar encontrarás:

```
dist/
├── SUBIBAJA.exe                    # Ejecutable principal
└── SUBIBAJA_Portable/              # Paquete portable (opcional)
    ├── SUBIBAJA.exe
    ├── Ejecutar_SUBIBAJA.bat
    ├── README.md
    └── logs/
```

## Distribución

### Opción A: Solo EXE
Distribuir: `dist/SUBIBAJA.exe`
- Tamaño: ~25-35 MB
- Todo incluido (Python, pygame, assets)
- No requiere instalación

### Opción B: Paquete Portable
Distribuir: carpeta `dist/SUBIBAJA_Portable/`
- Incluye launcher .bat
- Incluye documentación
- Carpeta logs pre-creada

## Requisitos del Usuario Final

### Windows
- Windows 7 o superior
- Visual C++ Redistributable 2015-2022
  - Descarga: https://aka.ms/vs/17/release/vc_redist.x64.exe
  - (Usualmente ya está instalado)

### Sin requisitos adicionales
- ❌ No necesita Python
- ❌ No necesita pip
- ❌ No necesita instalar nada más

## Solución de Problemas

### Error: "PyInstaller no encontrado"
```bash
pip install pyinstaller
```

### Error: "No se puede compilar"
Verifica que estés en el directorio correcto:
```bash
cd py_subibaja
python build.py
```

### Error al ejecutar el EXE
Si el ejecutable no inicia:
1. Instalar Visual C++ Redistributable
2. Desactivar antivirus temporalmente
3. Ejecutar como administrador

### EXE muy grande
Es normal. Incluye:
- Intérprete Python (~15 MB)
- Biblioteca pygame (~10 MB)
- Assets de audio (~500 KB)
- Código de la aplicación

## Personalización

### Agregar un ícono
1. Coloca `icon.ico` en `assets/`
2. Ejecuta `build.py` nuevamente
3. El EXE tendrá tu ícono personalizado

### Cambiar nombre del ejecutable
Edita `build.py`, línea:
```python
'--name=SUBIBAJA',  # Cambia aquí
```

## Verificación Post-Compilación

Después de compilar, prueba:

```bash
cd dist
SUBIBAJA.exe
```

Verifica:
- ✅ La ventana se abre en pantalla completa
- ✅ Se ven los 4 equipos
- ✅ La escala de puntos está visible
- ✅ Las teclas funcionan (1-4, flechas, Escape)
- ✅ El audio funciona (si pygame está incluido)
- ✅ Se crea el archivo de log

## Tiempo de Compilación

- Primera vez: 2-5 minutos
- Compilaciones posteriores: 1-2 minutos

## Tamaño del Ejecutable

- Con pygame: ~30-35 MB
- Sin comprimir: ~25-30 MB
- Comprimido (ZIP): ~12-15 MB
