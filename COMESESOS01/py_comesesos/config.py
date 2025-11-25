#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Configuration constants for ComeSesos application
"""

import os
from pathlib import Path

# Application paths
APP_DIR = Path(__file__).parent
PARENT_DIR = APP_DIR.parent
DATA_DIR = APP_DIR / "data"
CACHE_DIR = APP_DIR / "cache"
IMAGES_DIR = APP_DIR / "images"
AUDIO_DIR = APP_DIR / "audio"

# Ensure directories exist
DATA_DIR.mkdir(exist_ok=True)
CACHE_DIR.mkdir(exist_ok=True)
IMAGES_DIR.mkdir(exist_ok=True)
AUDIO_DIR.mkdir(exist_ok=True)

# File paths
EXCEL_FILE_NAME = "comesesos01.xls"
QUESTIONS_CACHE = CACHE_DIR / "questions_cache.json"
TIMER_AUDIO = "tictac.wav"
ANSWER_AUDIO = "Musica-Abrir.wav"
TIMEOVER_IMAGE = "timeover.gif"

# Excel worksheet names
WORKSHEETS = {
    "Grupo 1": "GRUPO1$",
    "Grupo 2": "GRUPO2$",
    "Grupo 3": "GRUPO3$",
    "Final": "Final$"
}

# Button index to question key mapping (1-20 to A1-Z4)
BUTTON_TO_KEY = {
    1: "A1", 2: "C1", 3: "L1", 4: "Q1", 5: "Z1",
    6: "A2", 7: "C2", 8: "L2", 9: "Q2", 10: "Z2",
    11: "A3", 12: "C3", 13: "L3", 14: "Q3", 15: "Z3",
    16: "A4", 17: "C4", 18: "L4", 19: "Q4", 20: "Z4"
}

# Categories
CATEGORIES = ["A", "C", "L", "Q", "Z"]
CATEGORY_NAMES = {
    "A": "Azul",
    "C": "Cultura",
    "L": "Lógica",
    "Q": "Química",
    "Z": "Zona"
}

# Timer configuration
DEFAULT_TIMER_SECONDS = 10

# Colors (VB6 hex colors converted to Tkinter format)
# VB6: &H00RRGGBB -> Tkinter: #BBGGRR (reversed BGR)
COLORS = {
    "form_background": "#00C0C0",      # Maroon &H00C00000 -> #0000C0
    "button_background": "#00FFFF",    # Yellow &H00FFFF00
    "button_foreground": "#000000",    # Black
    "shape_background": "#00C0C0",     # Maroon &H00C00000
    "shape_border": "#8080FF",         # Pink &H00FF8080
    "text_background": "#8080FF",      # Pink &H00FF8080
    "text_foreground": "#C0FFFF",      # Light Yellow &H00FFFFC0
    "timer_foreground": "#0000FF",     # Red &H000000FF
    "window_background": "#800000"     # Dark maroon
}

# Fonts
FONTS = {
    "button": ("Arial Black", 24, "italic"),
    "question": ("MS Sans Serif", 24),
    "timer": ("Arial", 48),
    "category": ("Arial Black", 16, "bold"),
    "default": ("MS Sans Serif", 10)
}

# UI Layout
GRID_ROWS = 4
GRID_COLS = 5
BUTTON_WIDTH = 8
BUTTON_HEIGHT = 3
QUESTION_TEXT_MAX_LENGTH = 500

# Window settings
WINDOW_TITLE = "ComeSesos Ver 2.0 (CECyTEM Jornada Académica)"
QUESTION_WINDOW_TITLE = "Pregunta"
