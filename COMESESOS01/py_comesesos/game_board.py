#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Game board UI for ComeSesos application
Main 5x4 question grid interface
"""

import tkinter as tk
from tkinter import ttk, messagebox
from typing import Dict, Optional

from config import (
    FONTS, COLORS, BUTTON_TO_KEY, CATEGORIES, CATEGORY_NAMES,
    WORKSHEETS, GRID_ROWS, GRID_COLS, BUTTON_WIDTH, BUTTON_HEIGHT,
    DEFAULT_TIMER_SECONDS
)
from data_loader import load_questions, DataLoader
from question_dialog import QuestionDialog


class GameBoard(tk.Frame):
    """Main game board with 5x4 question grid"""
    
    def __init__(self, parent):
        """Initialize game board"""
        super().__init__(parent, bg=COLORS["window_background"])
        
        # Data loader
        self.data_loader: DataLoader = load_questions()
        
        # Current state
        self.current_group = "Grupo 1"
        self.timer_seconds = DEFAULT_TIMER_SECONDS
        self.buttons: Dict[int, tk.Button] = {}
        self.button_states: Dict[int, bool] = {}  # True = enabled, False = disabled
        
        # Context menu
        self.context_menu = None
        self.context_button_index = None
        
        # Create UI
        self._create_widgets()
        
        # Initialize button states
        self._reset_all_buttons()
    
    def _create_widgets(self):
        """Create and layout all widgets"""
        # Main container
        main_container = tk.Frame(self, bg=COLORS["window_background"])
        main_container.pack(fill=tk.BOTH, expand=True, padx=20, pady=20)
        
        # Top section - Category headers
        header_frame = tk.Frame(main_container, bg=COLORS["window_background"])
        header_frame.pack(fill=tk.X, pady=(0, 10))
        
        self._create_category_headers(header_frame)
        
        # Middle section - Question grid
        grid_frame = tk.Frame(main_container, bg=COLORS["window_background"])
        grid_frame.pack(fill=tk.BOTH, expand=True)
        
        self._create_question_grid(grid_frame)
        
        # Bottom section - Controls
        controls_frame = tk.Frame(main_container, bg=COLORS["window_background"])
        controls_frame.pack(fill=tk.X, pady=(10, 0))
        
        self._create_controls(controls_frame)
        
        # Create context menu
        self._create_context_menu()
    
    def _create_category_headers(self, parent):
        """Create category header labels"""
        for col, category in enumerate(CATEGORIES):
            # Container for each category
            cat_frame = tk.Frame(
                parent,
                bg=COLORS["shape_background"],
                relief=tk.RAISED,
                borderwidth=3,
                highlightbackground=COLORS["shape_border"],
                highlightthickness=2
            )
            cat_frame.grid(row=0, column=col, padx=5, pady=5, sticky='nsew')
            parent.grid_columnconfigure(col, weight=1)
            
            # Category label
            label = tk.Label(
                cat_frame,
                text=f"{category}\n{CATEGORY_NAMES.get(category, '')}",
                font=FONTS["category"],
                bg=COLORS["shape_background"],
                fg=COLORS["text_foreground"],
                pady=10
            )
            label.pack(fill=tk.BOTH, expand=True)
    
    def _create_question_grid(self, parent):
        """Create 5x4 grid of question buttons"""
        # Create a frame for each column to mimic VB6 Shape containers
        for col in range(GRID_COLS):
            # Column container (Shape equivalent)
            col_frame = tk.Frame(
                parent,
                bg=COLORS["shape_background"],
                relief=tk.SUNKEN,
                borderwidth=2,
                highlightbackground=COLORS["shape_border"],
                highlightthickness=1
            )
            col_frame.grid(row=0, column=col, padx=3, pady=3, sticky='nsew')
            parent.grid_columnconfigure(col, weight=1)
            
            # Create buttons in this column
            for row in range(GRID_ROWS):
                # Calculate button index (1-20)
                button_index = row * GRID_COLS + col + 1
                question_key = BUTTON_TO_KEY[button_index]
                
                # Create button
                btn = tk.Button(
                    col_frame,
                    text=question_key,
                    font=FONTS["button"],
                    bg=COLORS["button_background"],
                    fg=COLORS["button_foreground"],
                    width=BUTTON_WIDTH,
                    height=BUTTON_HEIGHT,
                    relief=tk.RAISED,
                    borderwidth=3,
                    command=lambda idx=button_index: self._on_button_click(idx)
                )
                btn.grid(row=row, column=0, padx=5, pady=5, sticky='nsew')
                col_frame.grid_rowconfigure(row, weight=1)
                
                # Bind right-click
                btn.bind("<Button-3>", lambda e, idx=button_index: self._on_right_click(e, idx))
                
                # Store button reference
                self.buttons[button_index] = btn
                self.button_states[button_index] = True
        
        parent.grid_rowconfigure(0, weight=1)
    
    def _create_controls(self, parent):
        """Create control panel with group selector"""
        # Label
        label = tk.Label(
            parent,
            text="Seleccionar Grupo:",
            font=FONTS["default"],
            bg=COLORS["window_background"],
            fg="white"
        )
        label.pack(side=tk.LEFT, padx=(0, 10))
        
        # Group selector dropdown
        self.group_var = tk.StringVar(value=self.current_group)
        self.group_combo = ttk.Combobox(
            parent,
            textvariable=self.group_var,
            values=list(WORKSHEETS.keys()),
            state="readonly",
            font=FONTS["default"],
            width=15
        )
        self.group_combo.pack(side=tk.LEFT)
        self.group_combo.bind("<<ComboboxSelected>>", self._on_group_change)
        
        # Reload button
        reload_btn = tk.Button(
            parent,
            text="Recargar Excel",
            font=FONTS["default"],
            command=self._reload_excel,
            width=15
        )
        reload_btn.pack(side=tk.LEFT, padx=10)
        
        # Reset buttons
        reset_btn = tk.Button(
            parent,
            text="Reiniciar Botones",
            font=FONTS["default"],
            command=self._reset_all_buttons,
            width=15
        )
        reset_btn.pack(side=tk.LEFT, padx=5)
    
    def _create_context_menu(self):
        """Create right-click context menu"""
        self.context_menu = tk.Menu(self, tearoff=0)
        self.context_menu.add_command(label="Habilitar", command=self._enable_button)
        self.context_menu.add_command(label="Deshabilitar", command=self._disable_button)
    
    def _on_button_click(self, button_index: int):
        """Handle question button click"""
        if not self.button_states.get(button_index, True):
            return  # Button is disabled
        
        # Get question key
        question_key = BUTTON_TO_KEY[button_index]
        
        # Get question data
        question_data = self.data_loader.get_question(self.current_group, question_key)
        
        if not question_data:
            messagebox.showwarning(
                "Pregunta no encontrada",
                f"No se encontró la pregunta '{question_key}' en {self.current_group}"
            )
            return
        
        # Disable button
        self._set_button_state(button_index, False)
        
        # Show question dialog
        dialog = QuestionDialog(
            self.winfo_toplevel(),
            question_text=question_data['pregunta'],
            answer_text=question_data['respuesta'],
            timer_seconds=self.timer_seconds
        )
        
        # Wait for dialog to close
        self.wait_window(dialog)
    
    def _on_right_click(self, event, button_index: int):
        """Handle right-click on button"""
        self.context_button_index = button_index
        try:
            self.context_menu.tk_popup(event.x_root, event.y_root)
        finally:
            self.context_menu.grab_release()
    
    def _enable_button(self):
        """Enable the right-clicked button"""
        if self.context_button_index:
            self._set_button_state(self.context_button_index, True)
    
    def _disable_button(self):
        """Disable the right-clicked button"""
        if self.context_button_index:
            self._set_button_state(self.context_button_index, False)
    
    def _set_button_state(self, button_index: int, enabled: bool):
        """Set button enabled/disabled state"""
        if button_index in self.buttons:
            btn = self.buttons[button_index]
            self.button_states[button_index] = enabled
            
            if enabled:
                btn.config(
                    state=tk.NORMAL,
                    bg=COLORS["button_background"],
                    relief=tk.RAISED
                )
            else:
                btn.config(
                    state=tk.DISABLED,
                    bg="#CCCCCC",
                    relief=tk.SUNKEN
                )
    
    def _reset_all_buttons(self):
        """Re-enable all buttons"""
        for button_index in self.buttons.keys():
            self._set_button_state(button_index, True)
        print("All buttons reset")
    
    def _on_group_change(self, event=None):
        """Handle group selection change"""
        new_group = self.group_var.get()
        if new_group != self.current_group:
            self.current_group = new_group
            print(f"Changed to {new_group}")
            
            # Reset all buttons when changing groups
            self._reset_all_buttons()
    
    def _reload_excel(self):
        """Reload data from Excel file"""
        try:
            self.data_loader.reload_from_excel()
            messagebox.showinfo("Éxito", "Datos recargados del archivo Excel")
            self._reset_all_buttons()
        except Exception as e:
            messagebox.showerror("Error", f"Error al recargar datos:\n{str(e)}")


if __name__ == "__main__":
    # Test the game board
    root = tk.Tk()
    root.title("ComeSesos - Test")
    root.state('zoomed')
    
    board = GameBoard(root)
    board.pack(fill=tk.BOTH, expand=True)
    
    root.mainloop()
