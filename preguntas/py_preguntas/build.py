import PyInstaller.__main__
import os

# Build the exe
PyInstaller.__main__.run([
    'main.py',
    '--onefile',
    '--windowed',
    '--name=TableroPreguntas',
    '--add-data=PREGUNTAS.xlsx;.',
    '--add-data=*.wav;.'
])