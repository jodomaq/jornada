#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Question dialog window for ComeSesos application
Modal dialog displaying questions with countdown timer
"""

import tkinter as tk
from tkinter import ttk
from typing import Optional, Callable
from PIL import Image, ImageTk

from config import (
    FONTS, COLORS, QUESTION_WINDOW_TITLE,
    QUESTION_TEXT_MAX_LENGTH, TIMEOVER_IMAGE,
    IMAGES_DIR, PARENT_DIR, APP_DIR
)
from audio_manager import get_audio_manager


class QuestionDialog(tk.Toplevel):
    """Modal dialog for displaying questions and answers with timer"""
    
    def __init__(self, parent, question_text: str, answer_text: str, 
                 timer_seconds: int, on_close: Optional[Callable] = None):
        """
        Initialize question dialog
        
        Args:
            parent: Parent window
            question_text: Question text to display
            answer_text: Answer text to reveal
            timer_seconds: Countdown timer duration in seconds
            on_close: Optional callback when dialog closes
        """
        super().__init__(parent)
        
        self.question_text = question_text
        self.answer_text = answer_text
        self.timer_seconds = timer_seconds
        self.current_time = timer_seconds
        self.on_close_callback = on_close
        self.timer_running = False
        self.timer_id = None
        self.audio = get_audio_manager()
        
        # Configure window
        self.title(QUESTION_WINDOW_TITLE)
        self.geometry("800x600")
        self.resizable(True, True)
        
        # Make modal
        self.transient(parent)
        self.grab_set()
        
        # Create UI
        self._create_widgets()
        
        # Center on parent
        self._center_on_parent(parent)
        
        # Force update to ensure widgets are displayed
        self.update_idletasks()
        
        # Handle window close
        self.protocol("WM_DELETE_WINDOW", self._on_close)
    
    def _create_widgets(self):
        """Create and layout all widgets"""
        print("Creating widgets...")
        
        # Main container
        main_frame = tk.Frame(self, bg=COLORS["window_background"])
        main_frame.pack(fill=tk.BOTH, expand=True, padx=20, pady=20)
        print(f"Main frame created: {main_frame.winfo_exists()}")
        
        # Question/Answer text display
        text_frame = tk.Frame(main_frame, bg=COLORS["text_background"], 
                             relief=tk.RAISED, borderwidth=3)
        text_frame.pack(fill=tk.BOTH, expand=True, pady=(0, 10))
        print(f"Text frame created: {text_frame.winfo_exists()}")
        
        # Text widget (for multi-line support)
        self.text_display = tk.Text(
            text_frame,
            font=FONTS["question"],
            bg=COLORS["text_background"],
            fg=COLORS["text_foreground"],
            wrap=tk.WORD,
            relief=tk.FLAT,
            padx=20,
            pady=20,
            state=tk.DISABLED,
            height=10
        )
        self.text_display.pack(fill=tk.BOTH, expand=True)
        print(f"Text display created: {self.text_display.winfo_exists()}")
        
        # Set initial question text
        self._set_text(self.question_text)
        
        # Time Over image placeholder (initially hidden)
        self.timeover_frame = tk.Frame(text_frame, bg=COLORS["text_background"])
        self.timeover_label = tk.Label(
            self.timeover_frame,
            text="¡TIEMPO AGOTADO!",
            font=("Arial Black", 48, "bold"),
            bg=COLORS["text_background"],
            fg="#FF0000"
        )
        self.timeover_label.pack(expand=True)
        
        # Try to load timeover image if available
        self._load_timeover_image()
        
        # Bottom frame for timer and buttons
        bottom_frame = tk.Frame(main_frame, bg=COLORS["window_background"])
        bottom_frame.pack(fill=tk.X, side=tk.BOTTOM, pady=10)
        print(f"Bottom frame created: {bottom_frame.winfo_exists()}")
        
        # Buttons frame (left side)
        buttons_frame = tk.Frame(bottom_frame, bg=COLORS["window_background"])
        buttons_frame.pack(side=tk.LEFT, padx=5)
        print(f"Buttons frame created: {buttons_frame.winfo_exists()}")
        
        # Respuesta button (Show Answer)
        self.btn_answer = tk.Button(
            buttons_frame,
            text="Respuesta",
            font=FONTS["default"],
            command=self._show_answer,
            width=15,
            height=2,
            bg="#4CAF50",
            fg="white"
        )
        self.btn_answer.grid(row=0, column=0, padx=5)
        print(f"Answer button created: {self.btn_answer.winfo_exists()}")
        
        # Aceptar button (Close)
        self.btn_close = tk.Button(
            buttons_frame,
            text="Aceptar",
            font=FONTS["default"],
            command=self._on_close,
            width=15,
            height=2,
            bg="#2196F3",
            fg="white"
        )
        self.btn_close.grid(row=0, column=1, padx=5)
        print(f"Close button created: {self.btn_close.winfo_exists()}")
        
        # Corre Tiempo button (Start Timer)
        self.btn_start_timer = tk.Button(
            buttons_frame,
            text="Corre Tiempo",
            font=FONTS["default"],
            command=self._start_timer,
            width=15,
            height=2,
            bg="#FF9800",
            fg="white"
        )
        self.btn_start_timer.grid(row=0, column=2, padx=5)
        print(f"Start timer button created: {self.btn_start_timer.winfo_exists()}")
        
        # Timer display (right side)
        timer_frame = tk.Frame(bottom_frame, bg=COLORS["window_background"])
        timer_frame.pack(side=tk.RIGHT, padx=20)
        print(f"Timer frame created: {timer_frame.winfo_exists()}")
        
        self.timer_label = tk.Label(
            timer_frame,
            text=f"{self.timer_seconds}",
            font=FONTS["timer"],
            fg=COLORS["timer_foreground"],
            bg=COLORS["window_background"],
            width=5
        )
        self.timer_label.pack()
        print(f"Timer label created with text: {self.timer_label['text']}")
        
        # Force update
        self.update()
        print("Widgets creation completed")
    
    def _load_timeover_image(self):
        """Try to load the timeover image if available"""
        possible_paths = [
            IMAGES_DIR / TIMEOVER_IMAGE,
            PARENT_DIR / TIMEOVER_IMAGE,
            APP_DIR / TIMEOVER_IMAGE
        ]
        
        for path in possible_paths:
            if path.exists():
                try:
                    img = Image.open(path)
                    # Resize if needed
                    img = img.resize((400, 300), Image.Resampling.LANCZOS)
                    self.timeover_image = ImageTk.PhotoImage(img)
                    self.timeover_label.configure(image=self.timeover_image, text="")
                    print(f"Loaded timeover image: {path}")
                    return
                except Exception as e:
                    print(f"Error loading timeover image: {e}")
        
        print("Timeover image not found, using text placeholder")
    
    def _set_text(self, text: str):
        """Set text in the display"""
        self.text_display.config(state=tk.NORMAL)
        self.text_display.delete(1.0, tk.END)
        self.text_display.insert(1.0, text)
        self.text_display.tag_configure("center", justify='center')
        self.text_display.tag_add("center", 1.0, tk.END)
        self.text_display.config(state=tk.DISABLED)
    
    def _start_timer(self):
        """Start the countdown timer"""
        print(f"_start_timer called! Timer running: {self.timer_running}")
        print(f"Audio manager: {self.audio}")
        
        if self.timer_running:
            print("Timer already running, returning")
            return
        
        self.timer_running = True
        self.btn_start_timer.config(state=tk.DISABLED)
        print("Timer started, button disabled")
        
        # Play timer sound
        try:
            self.audio.play_timer_sound(loops=-1)  # Loop indefinitely
            print("Timer sound started")
        except Exception as e:
            print(f"Error playing timer sound: {e}")
        
        # Start countdown
        self._tick()
    
    def _tick(self):
        """Timer tick - decrement counter"""
        if not self.timer_running:
            return
        
        if self.current_time > 0:
            self.timer_label.config(text=str(self.current_time))
            self.current_time -= 1
            # Schedule next tick in 1 second
            self.timer_id = self.after(1000, self._tick)
        else:
            # Time's up!
            self._show_time_over()
    
    def _show_time_over(self):
        """Show time over image/message"""
        self.timer_running = False
        self.audio.stop_timer_sound()
        
        # Hide text display, show timeover
        self.text_display.pack_forget()
        self.timeover_frame.pack(fill=tk.BOTH, expand=True)
    
    def _show_answer(self):
        """Reveal the answer"""
        # Stop timer if running
        if self.timer_running:
            self.timer_running = False
            if self.timer_id:
                self.after_cancel(self.timer_id)
                self.timer_id = None
        
        # Stop timer sound
        self.audio.stop_timer_sound()
        
        # Hide timeover if shown
        self.timeover_frame.pack_forget()
        
        # Show text display
        if not self.text_display.winfo_ismapped():
            self.text_display.pack(fill=tk.BOTH, expand=True)
        
        # Set answer text
        self._set_text(self.answer_text)
        
        # Play answer sound
        self.audio.play_answer_sound()
        
        # Disable timer button
        self.btn_start_timer.config(state=tk.DISABLED)
    
    def _center_on_parent(self, parent):
        """Center dialog on parent window"""
        self.update_idletasks()
        
        # Get parent position and size
        parent_x = parent.winfo_x()
        parent_y = parent.winfo_y()
        parent_width = parent.winfo_width()
        parent_height = parent.winfo_height()
        
        # Get dialog size
        dialog_width = self.winfo_width()
        dialog_height = self.winfo_height()
        
        # Calculate center position
        x = parent_x + (parent_width - dialog_width) // 2
        y = parent_y + (parent_height - dialog_height) // 2
        
        self.geometry(f"+{x}+{y}")
    
    def _on_close(self):
        """Handle dialog close"""
        # Stop timer
        if self.timer_running:
            self.timer_running = False
            if self.timer_id:
                self.after_cancel(self.timer_id)
                self.timer_id = None
        
        # Stop all sounds
        self.audio.stop_all_sounds()
        
        # Call callback if provided
        if self.on_close_callback:
            self.on_close_callback()
        
        # Destroy dialog
        self.grab_release()
        self.destroy()


if __name__ == "__main__":
    # Test the question dialog
    root = tk.Tk()
    root.title("Test")
    root.geometry("400x300")
    
    def show_dialog():
        dialog = QuestionDialog(
            root,
            question_text="¿Cuál es la capital de México?",
            answer_text="Ciudad de México (CDMX)",
            timer_seconds=10
        )
        root.wait_window(dialog)
    
    btn = tk.Button(root, text="Show Question", command=show_dialog)
    btn.pack(pady=20)
    
    root.mainloop()
