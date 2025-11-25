#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
ComeSesos - Quiz Game Application
Main Entry Point

Original VB6: L.I. José Donato Maldonado Quiñónez
Python Conversion: 2025
"""

import tkinter as tk
import sys
from pathlib import Path

def get_resource_path(relative_path):
    """Get absolute path to resource, works for dev and for PyInstaller"""
    try:
        # PyInstaller creates a temp folder and stores path in _MEIPASS
        base_path = Path(sys._MEIPASS)
    except Exception:
        # Running in normal Python environment
        base_path = Path(__file__).parent
    
    return base_path / relative_path

# Add current directory to path
sys.path.insert(0, str(Path(__file__).parent))

from game_board import GameBoard


def main():
    """Initialize and run the ComeSesos application"""
    root = tk.Tk()
    root.title("ComeSesos Ver 2.0 (CECyTEM Jornada Académica)")
    
    # Set window to maximized state
    root.state('zoomed')
    
    # Create and pack the game board
    app = GameBoard(root)
    app.pack(fill=tk.BOTH, expand=True)
    
    # Start the application
    root.mainloop()


if __name__ == "__main__":
    main()
